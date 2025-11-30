import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import '../logging/app_logger.dart';
import 'exceptions.dart';
import 'failures.dart';

/// Centralized error handler
/// 
/// This class provides methods to handle errors and convert
/// exceptions to failures for functional error handling.
/// 
/// ## Usage
/// ```dart
/// final result = await ErrorHandler.handleAsync(() async {
///   return await apiClient.fetchData();
/// });
/// 
/// result.fold(
///   (failure) => showError(failure.message),
///   (data) => showData(data),
/// );
/// ```
class ErrorHandler {
  ErrorHandler._();

  /// Handle async operations and return `Either<Failure, T>`
  static Future<Either<Failure, T>> handleAsync<T>(
    Future<T> Function() operation,
  ) async {
    try {
      final result = await operation();
      return Right(result);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } on AuthException catch (e) {
      return Left(AuthFailure(message: e.message, code: e.code));
    } on ValidationException catch (e) {
      return Left(ValidationFailure(message: e.message, errors: e.errors));
    } on PermissionException catch (e) {
      return Left(PermissionFailure(message: e.message));
    } catch (e, stackTrace) {
      AppLogger.error('Unexpected error', error: e, stackTrace: stackTrace);
      return Left(UnknownFailure(message: e.toString(), data: e));
    }
  }

  /// Handle sync operations and return `Either<Failure, T>`
  static Either<Failure, T> handleSync<T>(T Function() operation) {
    try {
      final result = operation();
      return Right(result);
    } catch (e, stackTrace) {
      AppLogger.error('Sync operation error', error: e, stackTrace: stackTrace);
      return Left(UnknownFailure(message: e.toString(), data: e));
    }
  }

  /// Convert DioException to Failure
  static Failure _handleDioError(DioException error) {
    AppLogger.error(
      'DioException',
      error: error,
      stackTrace: error.stackTrace,
    );

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkFailure(message: 'Connection timeout');

      case DioExceptionType.connectionError:
        return const NetworkFailure(message: 'No internet connection');

      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final responseData = error.response?.data;
        String message = 'Server error';
        
        if (responseData is Map<String, dynamic>) {
          message = responseData['message'] as String? ?? 
                    responseData['error'] as String? ??
                    'Server error';
        }

        if (statusCode != null) {
          return ServerFailure.fromStatusCode(statusCode, message);
        }
        return ServerFailure(message: message);

      case DioExceptionType.cancel:
        return const ServerFailure(message: 'Request cancelled');

      case DioExceptionType.badCertificate:
        return const ServerFailure(message: 'Invalid certificate');

      case DioExceptionType.unknown:
        if (error.error.toString().contains('SocketException')) {
          return const NetworkFailure(message: 'No internet connection');
        }
        return UnknownFailure(
          message: error.message ?? 'Unknown error occurred',
          data: error,
        );
    }
  }

  /// Get user-friendly error message from Failure
  static String getErrorMessage(Failure failure) {
    return failure.message;
  }

  /// Check if failure requires logout
  static bool shouldLogout(Failure failure) {
    if (failure is AuthFailure && failure.code == 401) {
      return true;
    }
    if (failure is ServerFailure && failure.code == 401) {
      return true;
    }
    return false;
  }
}
