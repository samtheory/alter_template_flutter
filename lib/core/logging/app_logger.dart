import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';
import 'package:talker_flutter/talker_flutter.dart';

/// Application logger
/// 
/// A centralized logging service that wraps `logger` and `talker` packages.
/// Provides consistent logging across the application.
/// 
/// ## Usage
/// ```dart
/// AppLogger.debug('Debug message');
/// AppLogger.info('Info message');
/// AppLogger.warning('Warning message');
/// AppLogger.error('Error message', error: exception, stackTrace: stackTrace);
/// ```
class AppLogger {
  AppLogger._();

  static late final Logger _logger;
  static late final Talker _talker;
  static bool _initialized = false;

  /// Initialize the logger
  static void initialize({bool enablePrettyPrinting = true}) {
    if (_initialized) return;

    _logger = Logger(
      printer: enablePrettyPrinting
          ? PrettyPrinter(
              methodCount: 2,
              errorMethodCount: 8,
              lineLength: 120,
              colors: true,
              printEmojis: true,
              dateTimeFormat: DateTimeFormat.dateAndTime,
            )
          : SimplePrinter(),
      level: kDebugMode ? Level.trace : Level.warning,
    );

    _talker = Talker(
      settings: TalkerSettings(
        enabled: true,
        useConsoleLogs: kDebugMode,
        maxHistoryItems: 1000,
      ),
    );

    _initialized = true;
  }

  /// Get Talker instance for UI integration
  static Talker get talker {
    if (!_initialized) initialize();
    return _talker;
  }

  /// Log a trace/verbose message
  static void trace(String message, {Object? error, StackTrace? stackTrace}) {
    if (!_initialized) initialize();
    _logger.t(message, error: error, stackTrace: stackTrace);
    _talker.verbose(message);
  }

  /// Log a debug message
  static void debug(String message, {Object? error, StackTrace? stackTrace}) {
    if (!_initialized) initialize();
    _logger.d(message, error: error, stackTrace: stackTrace);
    _talker.debug(message);
  }

  /// Log an info message
  static void info(String message, {Object? error, StackTrace? stackTrace}) {
    if (!_initialized) initialize();
    _logger.i(message, error: error, stackTrace: stackTrace);
    _talker.info(message);
  }

  /// Log a warning message
  static void warning(String message, {Object? error, StackTrace? stackTrace}) {
    if (!_initialized) initialize();
    _logger.w(message, error: error, stackTrace: stackTrace);
    _talker.warning(message);
  }

  /// Log an error message
  static void error(String message, {Object? error, StackTrace? stackTrace}) {
    if (!_initialized) initialize();
    _logger.e(message, error: error, stackTrace: stackTrace);
    if (error != null) {
      _talker.handle(error, stackTrace, message);
    } else {
      _talker.error(message);
    }
  }

  /// Log a fatal/critical message
  static void fatal(String message, {Object? error, StackTrace? stackTrace}) {
    if (!_initialized) initialize();
    _logger.f(message, error: error, stackTrace: stackTrace);
    _talker.critical(message);
  }

  /// Log network request (for Dio interceptor)
  static void logRequest(String method, String url, {dynamic data, Map<String, dynamic>? headers}) {
    if (!_initialized) initialize();
    _talker.logCustom(
      TalkerLog('[$method] $url'),
    );
    if (data != null) {
      _talker.verbose('Request body: $data');
    }
  }

  /// Log network response (for Dio interceptor)
  static void logResponse(int? statusCode, String url, {dynamic data, int? duration}) {
    if (!_initialized) initialize();
    _talker.logCustom(
      TalkerLog('[$statusCode] $url ${duration != null ? '(${duration}ms)' : ''}'),
    );
  }

  /// Log network error (for Dio interceptor)
  static void logNetworkError(String url, dynamic error, {StackTrace? stackTrace}) {
    if (!_initialized) initialize();
    _talker.handle(error, stackTrace, 'Network error: $url');
  }
}
