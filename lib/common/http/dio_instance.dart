import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:rey_test_app/common/http/interceptor/print_log_interceptor.dart';

class HttpMethod {
  HttpMethod._();
  static const String GET = "GET";

  static const String POST = "POST";

  static const String PUT = "PUT";

  static const String DELETE = "DELETE";
}

class DioInstance {
  static DioInstance? _instance;

  DioInstance._internal();

  static DioInstance get instance {
    return _instance ??= DioInstance._internal();
  }

  final Dio _dio = Dio();
  final Duration _defaultTimeout = const Duration(seconds: 30);
  // 缓存存储：path -> {etag, lastModified, data}
  final Map<String, Map<String, dynamic>> _cache = {};

  Future<void> initDio({
    required String baseUrl,
    String? method = HttpMethod.GET,
    Duration? connectTimeout,
    Duration? receiveTimeout,
    Duration? sendTimeout,
    ResponseType? responseType = ResponseType.json,
    String? contentType,
  }) async {
    _dio.options = BaseOptions(
      method: method,
      baseUrl: baseUrl,
      connectTimeout: connectTimeout ?? _defaultTimeout,
      receiveTimeout: receiveTimeout ?? _defaultTimeout,
      sendTimeout: sendTimeout ?? _defaultTimeout,
      responseType: responseType,
      contentType: contentType ?? 'application/json',
      headers: {
        'Accept': 'application/json',
        'User-Agent': 'Flutter/rey_test_app',
      },
    );

    debugPrint('Dio initialized with baseUrl: $baseUrl');
    debugPrint('connectTimeout: ${_defaultTimeout.inSeconds}s');
    
    //打印请求日志
    _dio.interceptors.add(PrintLogInterceptor());
    // 添加缓存拦截器
    _dio.interceptors.add(_CacheInterceptor(_cache));
  }

  ///get请求方式
  Future<Response> get({
    required String path,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return await _dio.get(
      path,
      queryParameters: queryParameters,
      cancelToken: cancelToken,
      options:
          options ??
          Options(
            method: HttpMethod.GET,
            receiveTimeout: _defaultTimeout,
            sendTimeout: _defaultTimeout,
          ),
    );
  }

  ///post请求方式
  Future<Response> post({
    required String path,
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return await _dio.post(
      path,
      data: data,
      queryParameters: queryParameters,
      cancelToken: cancelToken,
      options:
          options ??
          Options(
            method: HttpMethod.POST,
            receiveTimeout: _defaultTimeout,
            sendTimeout: _defaultTimeout,
          ),
    );
  }

  void changeBaseUrl(String baseUrl) {
    _dio.options.baseUrl = baseUrl;
  }
}

/// 缓存拦截器 - 处理 HTTP 缓存和 304 响应
class _CacheInterceptor extends InterceptorsWrapper {
  final Map<String, Map<String, dynamic>> cache;

  _CacheInterceptor(this.cache);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // GET 请求时，如果有缓存，添加缓存相关的请求头
    if (options.method == 'GET') {
      String cacheKey = options.uri.toString();
      if (cache.containsKey(cacheKey)) {
        var cachedData = cache[cacheKey]!;
        // 添加 If-None-Match 头（ETag）
        if (cachedData.containsKey('etag')) {
          options.headers['If-None-Match'] = cachedData['etag'];
          debugPrint('🔄 Adding If-None-Match: ${cachedData['etag']}');
        }
        // 添加 If-Modified-Since 头
        if (cachedData.containsKey('lastModified')) {
          options.headers['If-Modified-Since'] = cachedData['lastModified'];
          debugPrint('🔄 Adding If-Modified-Since: ${cachedData['lastModified']}');
        }
      }
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // 处理 304 Not Modified 响应
    if (response.statusCode == 304) {
      String cacheKey = response.realUri.toString();
      if (cache.containsKey(cacheKey)) {
        // 返回缓存的数据
        var cachedData = cache[cacheKey]!;
        response.statusCode = 200; // 将状态码改为 200
        response.data = cachedData['data']; // 使用缓存数据
        debugPrint('✅ 304 Not Modified - 使用缓存数据');
      }
    } else if (response.statusCode == 200 && response.requestOptions.method == 'GET') {
      // 保存成功的 GET 响应到缓存
      String cacheKey = response.realUri.toString();
      var cacheEntry = {
        'data': response.data,
        'timestamp': DateTime.now().millisecondsSinceEpoch,
      };

      // 保存 ETag
      if (response.headers.map['etag'] != null) {
        cacheEntry['etag'] = response.headers.map['etag']![0];
        debugPrint('💾 缓存 ETag: ${cacheEntry['etag']}');
      }

      // 保存 Last-Modified
      if (response.headers.map['last-modified'] != null) {
        cacheEntry['lastModified'] = response.headers.map['last-modified']![0];
        debugPrint('💾 缓存 Last-Modified: ${cacheEntry['lastModified']}');
      }

      cache[cacheKey] = cacheEntry;
      debugPrint('💾 缓存响应: $cacheKey');
    }
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // 如果是 304 错误响应，尝试从缓存返回
    if (err.response?.statusCode == 304) {
      String cacheKey = err.response?.realUri.toString() ?? '';
      if (cache.containsKey(cacheKey)) {
        var cachedData = cache[cacheKey]!;
        // 创建成功响应
        var successResponse = Response(
          requestOptions: err.requestOptions,
          data: cachedData['data'],
          statusCode: 200,
        );
        debugPrint('✅ 304 错误处理 - 返回缓存数据');
        handler.resolve(successResponse);
        return;
      }
    }
    super.onError(err, handler);
  }
}

