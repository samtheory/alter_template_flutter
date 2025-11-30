import 'package:dio/dio.dart';

import '../../logging/app_logger.dart';
import '../../error/exceptions.dart';

/// Error interceptor for global error handling
/// 
/// Handles:
/// - Network errors
/// - Server errors
/// - Timeout errors
/// - Logging all errors
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Log the error
    AppLogger.logNetworkError(
      err.requestOptions.path,
      err,
      stackTrace: err.stackTrace,
    );

    // Transform errors to custom exceptions
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        handler.reject(
          DioException(
            requestOptions: err.requestOptions,
            error: const TimeoutException(),
            type: err.type,
            response: err.response,
          ),
        );
        return;

      case DioExceptionType.connectionError:
        handler.reject(
          DioException(
            requestOptions: err.requestOptions,
            error: const NetworkException(),
            type: err.type,
            response: err.response,
          ),
        );
        return;

      case DioExceptionType.badResponse:
        final statusCode = err.response?.statusCode;
        final responseData = err.response?.data;
        
        String message = 'Server error';
        if (responseData is Map<String, dynamic>) {
          message = responseData['message'] as String? ?? 
                    responseData['error'] as String? ??
                    'Server error';
        }

        if (statusCode == 422) {
          // Validation error
          Map<String, List<String>>? errors;
          if (responseData is Map<String, dynamic> && 
              responseData['errors'] != null) {
            errors = (responseData['errors'] as Map<String, dynamic>).map(
              (key, value) => MapEntry(
                key,
                (value as List).cast<String>(),
              ),
            );
          }
          
          handler.reject(
            DioException(
              requestOptions: err.requestOptions,
              error: ValidationException(message: message, errors: errors),
              type: err.type,
              response: err.response,
            ),
          );
          return;
        }

        handler.reject(
          DioException(
            requestOptions: err.requestOptions,
            error: ServerException(message: message, code: statusCode),
            type: err.type,
            response: err.response,
          ),
        );
        return;

      case DioExceptionType.cancel:
        // Request was cancelled - don't transform
        break;

      case DioExceptionType.badCertificate:
        handler.reject(
          DioException(
            requestOptions: err.requestOptions,
            error: const ServerException(
              message: 'Invalid security certificate',
              code: 0,
            ),
            type: err.type,
            response: err.response,
          ),
        );
        return;

      case DioExceptionType.unknown:
        // Check for socket exception
        if (err.error.toString().contains('SocketException')) {
          handler.reject(
            DioException(
              requestOptions: err.requestOptions,
              error: const NetworkException(),
              type: err.type,
              response: err.response,
            ),
          );
          return;
        }
    }

    handler.next(err);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // Log successful responses
    AppLogger.logResponse(
      response.statusCode,
      response.requestOptions.path,
      data: response.data,
    );
    
    handler.next(response);
  }
}
