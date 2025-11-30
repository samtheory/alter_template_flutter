import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../config/app_config.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/error_interceptor.dart';

/// API Client using Dio
/// 
/// Configured with:
/// - Base URL from environment
/// - Auth interceptor for token management
/// - Error interceptor for global error handling
/// - Pretty logger for debugging
/// 
/// ## Usage
/// ```dart
/// final dio = ApiClient.instance;
/// final response = await dio.get('/users');
/// ```
class ApiClient {
  ApiClient._();

  static Dio? _instance;
  static AuthInterceptor? _authInterceptor;

  /// Get the singleton Dio instance
  static Dio get instance {
    _instance ??= _createDio();
    return _instance!;
  }

  /// Get auth interceptor (for accessing token refresh callback)
  static AuthInterceptor get authInterceptor {
    if (_authInterceptor == null) {
      instance; // Ensure instance is created
    }
    return _authInterceptor!;
  }

  /// Create and configure Dio instance
  static Dio _createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.apiBaseUrl,
        connectTimeout: Duration(milliseconds: AppConfig.connectTimeout),
        receiveTimeout: Duration(milliseconds: AppConfig.receiveTimeout),
        sendTimeout: Duration(milliseconds: AppConfig.connectTimeout),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Auth interceptor
    _authInterceptor = AuthInterceptor(dio);
    dio.interceptors.add(_authInterceptor!);

    // Error interceptor
    dio.interceptors.add(ErrorInterceptor());

    // Logger interceptor (only in debug mode)
    if (kDebugMode && AppConfig.enableLogging) {
      dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          error: true,
          compact: true,
          maxWidth: 120,
        ),
      );
    }

    return dio;
  }

  /// Reset instance (useful for logout)
  static void reset() {
    _instance = null;
    _authInterceptor = null;
  }

  /// Set on logout callback
  static void setOnLogout(VoidCallback callback) {
    authInterceptor.onLogout = callback;
  }
}
