/// Application constants
/// 
/// Contains all static constants used throughout the application.
/// These values should never change during runtime.
class AppConstants {
  AppConstants._();

  /// Application name
  static const String appName = 'Alter Template';

  /// Application version
  static const String appVersion = '0.1.0';

  /// Default animation duration
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);

  /// Default debounce duration
  static const Duration defaultDebounceDuration = Duration(milliseconds: 500);

  /// Default timeout duration for API calls
  static const Duration defaultTimeout = Duration(seconds: 30);

  /// Minimum password length
  static const int minPasswordLength = 8;

  /// Maximum password length
  static const int maxPasswordLength = 128;

  /// Default page size for pagination
  static const int defaultPageSize = 20;

  /// Maximum file upload size in bytes (10 MB)
  static const int maxFileUploadSize = 10 * 1024 * 1024;
}
