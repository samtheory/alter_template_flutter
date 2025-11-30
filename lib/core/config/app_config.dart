import 'package:flutter/foundation.dart';

/// Application configuration
/// 
/// Contains runtime configuration based on the current environment.
/// This configuration is immutable after app initialization.
class AppConfig {
  AppConfig._();

  static late final String baseUrl;
  static late final String apiVersion;
  static late final bool enableLogging;
  static late final bool enableCrashlytics;
  static late final int connectTimeout;
  static late final int receiveTimeout;

  /// Initialize app configuration
  /// Should be called once during app startup
  static void initialize({
    required String baseUrl,
    String apiVersion = 'v1',
    bool? enableLogging,
    bool enableCrashlytics = true,
    int connectTimeout = 30000,
    int receiveTimeout = 30000,
  }) {
    AppConfig.baseUrl = baseUrl;
    AppConfig.apiVersion = apiVersion;
    AppConfig.enableLogging = enableLogging ?? kDebugMode;
    AppConfig.enableCrashlytics = enableCrashlytics;
    AppConfig.connectTimeout = connectTimeout;
    AppConfig.receiveTimeout = receiveTimeout;
  }

  /// Full API base URL with version
  static String get apiBaseUrl => '$baseUrl/api/$apiVersion';
}
