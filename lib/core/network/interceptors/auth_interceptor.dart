import 'package:dio/dio.dart';

import '../../logging/app_logger.dart';
import '../../services/storage_service.dart';
import '../../constants/api_constants.dart';

/// Authentication interceptor for Dio
/// 
/// Handles:
/// - Adding bearer token to requests
/// - Token refresh on 401 errors
/// - Logout on refresh token failure
/// 
/// ## Token Refresh Flow
/// 1. Request fails with 401
/// 2. Get refresh token from storage
/// 3. Call refresh token API
/// 4. Save new tokens
/// 5. Retry original request
/// 6. On refresh failure (400, 401, 403) -> logout
class AuthInterceptor extends Interceptor {
  final Dio _dio;
  bool _isRefreshing = false;
  final List<RequestOptions> _pendingRequests = [];

  /// Callback when logout is required
  VoidCallback? onLogout;

  AuthInterceptor(this._dio);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Skip auth for public endpoints
    if (_isPublicEndpoint(options.path)) {
      return handler.next(options);
    }

    // Add auth token if available
    final token = await StorageService.getAccessToken();
    if (token != null && token.isNotEmpty) {
      options.headers[ApiConstants.authorization] = 
          '${ApiConstants.bearer} $token';
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // Handle 401 Unauthorized
    if (err.response?.statusCode == 401 && !_isRefreshRequest(err.requestOptions)) {
      // Check if already refreshing
      if (_isRefreshing) {
        // Queue this request
        _pendingRequests.add(err.requestOptions);
        return;
      }

      _isRefreshing = true;

      try {
        // Attempt to refresh token
        final refreshed = await _refreshToken();
        
        if (refreshed) {
          // Retry original request with new token
          final newToken = await StorageService.getAccessToken();
          err.requestOptions.headers[ApiConstants.authorization] = 
              '${ApiConstants.bearer} $newToken';
          
          final response = await _dio.fetch(err.requestOptions);
          
          // Retry pending requests
          _retryPendingRequests();
          
          return handler.resolve(response);
        } else {
          // Refresh failed - logout
          _handleLogout();
          return handler.reject(err);
        }
      } catch (e) {
        AppLogger.error('Token refresh failed', error: e);
        _handleLogout();
        return handler.reject(err);
      } finally {
        _isRefreshing = false;
      }
    }

    handler.next(err);
  }

  /// Refresh access token using refresh token
  Future<bool> _refreshToken() async {
    try {
      final refreshToken = await StorageService.getRefreshToken();
      
      if (refreshToken == null || refreshToken.isEmpty) {
        AppLogger.warning('No refresh token available');
        return false;
      }

      // Create a new Dio instance without interceptors to avoid recursion
      final refreshDio = Dio(
        BaseOptions(
          baseUrl: _dio.options.baseUrl,
          connectTimeout: _dio.options.connectTimeout,
          receiveTimeout: _dio.options.receiveTimeout,
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      );

      final response = await refreshDio.post(
        ApiConstants.refreshToken,
        data: {'refresh_token': refreshToken},
      );

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        
        // Save new tokens
        await StorageService.saveTokens(
          accessToken: data['access_token'] as String,
          refreshToken: data['refresh_token'] as String?,
        );

        AppLogger.info('Token refreshed successfully');
        return true;
      }

      return false;
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode;
      
      // On 400, 401, 403 - logout
      if (statusCode == 400 || statusCode == 401 || statusCode == 403) {
        AppLogger.warning('Refresh token rejected with status: $statusCode');
        return false;
      }
      
      rethrow;
    }
  }

  /// Retry all pending requests with new token
  void _retryPendingRequests() async {
    final token = await StorageService.getAccessToken();
    
    for (final request in _pendingRequests) {
      request.headers[ApiConstants.authorization] = '${ApiConstants.bearer} $token';
      try {
        await _dio.fetch(request);
      } catch (e) {
        AppLogger.error('Failed to retry request: ${request.path}', error: e);
      }
    }
    
    _pendingRequests.clear();
  }

  /// Handle logout
  void _handleLogout() async {
    AppLogger.info('Logging out due to authentication failure');
    
    // Clear tokens
    await StorageService.clearTokens();
    
    // Call logout callback
    onLogout?.call();
    
    // Clear pending requests
    _pendingRequests.clear();
  }

  /// Check if endpoint is public (no auth required)
  bool _isPublicEndpoint(String path) {
    const publicEndpoints = [
      ApiConstants.login,
      ApiConstants.register,
      ApiConstants.forgotPassword,
    ];
    return publicEndpoints.any((endpoint) => path.contains(endpoint));
  }

  /// Check if this is a refresh token request
  bool _isRefreshRequest(RequestOptions options) {
    return options.path.contains(ApiConstants.refreshToken);
  }
}

/// Callback type alias
typedef VoidCallback = void Function();
