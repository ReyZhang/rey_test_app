# Rey Test App

This is the `rey_test_app` Flutter demo/starter project. It shows a common
Flutter app structure and implements a few real-world concerns:

- App initialization (global keys, ScreenUtil)
- HTTP client wrapping (Dio), including ETag/Last-Modified caching
- Basic navigation using GetX
- Responsive layout using flutter_screenutil
- Image caching, toasts, persistent storage, and network checks

This README documents how to run the project, developer workflows (codegen,
tests), and notes about the HTTP caching behavior implemented in the app.

## Table of contents

- Features
- Requirements
- Quick start
- Common commands
- Project structure (high level)
- HTTP / caching behavior (ETag / 304)
- Developer notes (code generation, linting)
- Troubleshooting
- Contributing & next steps

## Features

- GetX for routing and controllers
- Dio HTTP wrapper with a small in-memory cache that honors ETag /
	Last-Modified and maps 304 responses to cached data
- Persistent storage with `shared_preferences` (used for saved token)
- Responsive design with `flutter_screenutil`
- Cached images with `cached_network_image`
- Network connectivity detection with `connectivity_plus`
- UI helpers: gradient buttons, sign-in buttons, staggered/waterfall flows,
	and shimmer placeholders

## Requirements

- Flutter SDK (compatible with the project Dart SDK constraint ^3.7.2)
- Android toolchain for Android builds or Xcode for iOS builds

Confirm your setup:

```bash
flutter --version
```

## Quick start

1. Clone and open the project:

```bash
git clone <repo-url>
cd rey_test_app
```

2. Install dependencies:

```bash
flutter pub get
```

3. (Optional) If you change JSON-serializable models, generate code:

```bash
dart run build_runner build
```

4. Run on a connected device or simulator:

```bash
flutter run --flavor dev
```

## Common commands

- Run analyzer:

```bash
flutter analyze
```

- Run tests:

```bash
flutter test
```

- Clean and refresh dependencies:

```bash
flutter clean
flutter pub get
```

## Project structure (important files)

- `lib/main.dart` — app entrypoint; initializes `DioInstance`, ScreenUtil,
	SharedPreferences and network state.
- `lib/app.dart` — builds `GetMaterialApp`, theme and initial routing.
- `lib/common/http/dio_instance.dart` — central Dio wrapper, default options
	and an in-memory cache interceptor that handles ETag/If-None-Match and
	If-Modified-Since / 304 responses.
- `lib/common/http/api_service.dart` — thin API layer that calls the Dio
	wrapper and parses responses into models.
- `lib/common/` — contains routing, theme, utils, and other shared code.
- `lib/pages/` — app pages (splash, login, main, etc.).
- `lib/models/` — JSON-serializable data models.

## HTTP & caching behavior (important)

This project uses a small in-memory caching mechanism in
`DioInstance`:

- When a GET request is made, if a cached entry exists for the full request
	URL, the client adds `If-None-Match` (ETag) and/or `If-Modified-Since`
	headers.
- If the server returns `304 Not Modified`, the cache interceptor returns
	the previously cached response body (and maps 304 → 200 for callers).
- When the server returns `200 OK` for a GET, the interceptor saves the
	response body and stores `ETag` / `Last-Modified` headers (if present)
	for future conditional requests.

Notes:

- Cache is currently in-memory only (cleared when the app restarts). If you
	need persistent caching, consider using `hive` or local files.
- The caching logic is implemented to minimize bandwidth for unchanged
	S3-hosted JSON files (this app loads JSON like `living-style.json`).

## Developer notes

- Code generation (models): `build_runner` + `json_serializable` are used.
	Run:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

- Linting: the project uses `flutter_lints`. Run `flutter analyze`.
- When adding custom `Options` to `DioInstance.get()` calls, avoid
	overriding `method` in `Options` (that would change the HTTP verb).

## Troubleshooting

- Network issues: the app checks connectivity with `connectivity_plus` and
	stores a boolean in `GLOBAL.NETWORK`. Ensure the device/simulator has
	network access.
- 304 responses: if you see `304 Not Modified` in logs, that is normal —
	the cache interceptor will return cached data. If you do not have cache
	yet, a 304 without a cached entry indicates the server expected a
	conditional request but the client had an out-of-sync header — try
	clearing the app data or disabling the cache logic temporarily.
- S3 / CORS: the app loads static JSON from an S3 bucket. If you get
	`403`/`404`, verify the S3 object path and permissions.
- JSON parsing errors: models expect certain field names (e.g.
	`name`, `image`, `rented_props_count`). If the JSON shape changes,
	update the model and re-run `build_runner`.

## Contributing & next steps

- Add a `LICENSE` file if you plan to publish the project.
- Add a GitHub Actions workflow to run `flutter analyze` and `flutter test` on
	PRs — I can scaffold a minimal CI file if you want.
- Consider adding persistent caching with `hive` or a small LRU cache if
	the JSON payloads are large.

## Contact

If you need help, open an issue with logs and a short description of the
problem. For HTTP issues include the request URL, response status code and
any relevant headers (ETag/Last-Modified) to speed up diagnosis.

---

If you'd like, I can:

- Add a minimal GitHub Actions CI workflow (analyze + test)
- Add badges to this README (analyze/test)
- Add a `CONTRIBUTING.md` and `LICENSE` (MIT / Apache-2.0 template)

Tell me which of these follow-ups you want and I'll add them.
