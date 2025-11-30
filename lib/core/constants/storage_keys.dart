/// Storage keys
/// 
/// Contains all keys used for local storage operations.
/// Centralized here to prevent typos and ensure consistency.
class StorageKeys {
  StorageKeys._();

  // ============================================
  // Auth Keys
  // ============================================
  static const String accessToken = 'access_token';
  static const String refreshToken = 'refresh_token';
  static const String tokenExpiry = 'token_expiry';
  static const String isLoggedIn = 'is_logged_in';

  // ============================================
  // User Keys
  // ============================================
  static const String userId = 'user_id';
  static const String userEmail = 'user_email';
  static const String userName = 'user_name';
  static const String userProfile = 'user_profile';
  static const String userData = 'user_data';

  // ============================================
  // Settings Keys
  // ============================================
  static const String themeMode = 'theme_mode';
  static const String themeColor = 'theme_color';
  static const String locale = 'locale';
  static const String isFirstLaunch = 'is_first_launch';
  static const String onboardingCompleted = 'onboarding_completed';

  // ============================================
  // Cache Keys
  // ============================================
  static const String lastSyncTime = 'last_sync_time';
  static const String cachedData = 'cached_data';
}
