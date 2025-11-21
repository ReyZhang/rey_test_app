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


## Developer notes

- Code generation (models): `build_runner` + `json_serializable` are used.
	Run:

```bash
dart pub run build_runner build 
```

- Linting: the project uses `flutter_lints`. Run `flutter analyze`.
- When adding custom `Options` to `DioInstance.get()` calls, avoid
	overriding `method` in `Options` (that would change the HTTP verb).


