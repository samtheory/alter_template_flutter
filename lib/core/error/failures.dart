import 'package:equatable/equatable.dart';

/// Base failure class for error handling
/// 
/// All failures in the application should extend this class.
/// This follows the functional programming approach where
/// we use `Either<Failure, Success>` for error handling.
/// 
/// ## Example
/// ```dart
/// Either<Failure, User> result = await userRepository.getUser(id);
/// result.fold(
///   (failure) => showError(failure.message),
///   (user) => showUser(user),
/// );
/// ```
abstract class Failure extends Equatable {
  final String message;
  final int? code;
  final dynamic data;

  const Failure({
    required this.message,
    this.code,
    this.data,
  });

  @override
  List<Object?> get props => [message, code, data];
}

/// Server failure for API errors
class ServerFailure extends Failure {
  const ServerFailure({
    required super.message,
    super.code,
    super.data,
  });

  factory ServerFailure.fromStatusCode(int statusCode, [String? message]) {
    switch (statusCode) {
      case 400:
        return ServerFailure(
          message: message ?? 'Bad request',
          code: statusCode,
        );
      case 401:
        return ServerFailure(
          message: message ?? 'Unauthorized',
          code: statusCode,
        );
      case 403:
        return ServerFailure(
          message: message ?? 'Forbidden',
          code: statusCode,
        );
      case 404:
        return ServerFailure(
          message: message ?? 'Not found',
          code: statusCode,
        );
      case 409:
        return ServerFailure(
          message: message ?? 'Conflict',
          code: statusCode,
        );
      case 422:
        return ServerFailure(
          message: message ?? 'Validation error',
          code: statusCode,
        );
      case 429:
        return ServerFailure(
          message: message ?? 'Too many requests',
          code: statusCode,
        );
      case 500:
        return ServerFailure(
          message: message ?? 'Internal server error',
          code: statusCode,
        );
      case 503:
        return ServerFailure(
          message: message ?? 'Service unavailable',
          code: statusCode,
        );
      default:
        return ServerFailure(
          message: message ?? 'Unknown server error',
          code: statusCode,
        );
    }
  }
}

/// Network failure for connection issues
class NetworkFailure extends Failure {
  const NetworkFailure({
    super.message = 'No internet connection',
    super.code,
  });
}

/// Cache failure for local storage issues
class CacheFailure extends Failure {
  const CacheFailure({
    super.message = 'Cache error occurred',
    super.code,
  });
}

/// Validation failure for input validation
class ValidationFailure extends Failure {
  final Map<String, List<String>>? errors;

  const ValidationFailure({
    required super.message,
    this.errors,
    super.code,
  });

  @override
  List<Object?> get props => [message, code, errors];
}

/// Authentication failure for auth-related errors
class AuthFailure extends Failure {
  const AuthFailure({
    required super.message,
    super.code,
  });

  static const invalidCredentials = AuthFailure(
    message: 'Invalid email or password',
    code: 401,
  );

  static const sessionExpired = AuthFailure(
    message: 'Session expired. Please login again',
    code: 401,
  );

  static const unauthorized = AuthFailure(
    message: 'You are not authorized to perform this action',
    code: 403,
  );
}

/// Permission failure for permission-related errors
class PermissionFailure extends Failure {
  const PermissionFailure({
    required super.message,
    super.code,
  });
}

/// Unknown/unexpected failure
class UnknownFailure extends Failure {
  const UnknownFailure({
    super.message = 'An unexpected error occurred',
    super.code,
    super.data,
  });
}
