/// Base exception for application errors
/// 
/// All custom exceptions should extend this class.
abstract class AppException implements Exception {
  final String message;
  final int? code;
  final dynamic data;

  const AppException({
    required this.message,
    this.code,
    this.data,
  });

  @override
  String toString() => 'AppException: $message (code: $code)';
}

/// Server exception for API errors
class ServerException extends AppException {
  const ServerException({
    required super.message,
    super.code,
    super.data,
  });

  @override
  String toString() => 'ServerException: $message (code: $code)';
}

/// Network exception for connection issues
class NetworkException extends AppException {
  const NetworkException({
    super.message = 'No internet connection',
    super.code,
  });

  @override
  String toString() => 'NetworkException: $message';
}

/// Cache exception for local storage issues
class CacheException extends AppException {
  const CacheException({
    super.message = 'Cache error occurred',
    super.code,
  });

  @override
  String toString() => 'CacheException: $message';
}

/// Authentication exception
class AuthException extends AppException {
  const AuthException({
    required super.message,
    super.code,
  });

  @override
  String toString() => 'AuthException: $message';

  /// Session expired exception
  static const sessionExpired = AuthException(
    message: 'Session expired',
    code: 401,
  );

  /// Invalid credentials exception
  static const invalidCredentials = AuthException(
    message: 'Invalid credentials',
    code: 401,
  );
}

/// Validation exception
class ValidationException extends AppException {
  final Map<String, List<String>>? errors;

  const ValidationException({
    required super.message,
    this.errors,
    super.code,
  });

  @override
  String toString() => 'ValidationException: $message, errors: $errors';
}

/// Timeout exception
class TimeoutException extends AppException {
  const TimeoutException({
    super.message = 'Request timed out',
    super.code,
  });

  @override
  String toString() => 'TimeoutException: $message';
}

/// Permission exception
class PermissionException extends AppException {
  const PermissionException({
    required super.message,
    super.code,
  });

  @override
  String toString() => 'PermissionException: $message';
}
