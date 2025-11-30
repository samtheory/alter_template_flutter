import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../constants/storage_keys.dart';

/// Secure storage service for tokens and sensitive data
/// 
/// Uses flutter_secure_storage for encrypted storage.
/// 
/// ## Usage
/// ```dart
/// // Save tokens
/// await StorageService.saveTokens(
///   accessToken: 'access_token',
///   refreshToken: 'refresh_token',
/// );
/// 
/// // Get access token
/// final token = await StorageService.getAccessToken();
/// 
/// // Clear tokens on logout
/// await StorageService.clearTokens();
/// ```
class StorageService {
  StorageService._();

  static FlutterSecureStorage? _storage;

  /// Get storage instance
  static FlutterSecureStorage get _instance {
    _storage ??= const FlutterSecureStorage(
      aOptions: AndroidOptions(
        encryptedSharedPreferences: true,
      ),
      iOptions: IOSOptions(
        accessibility: KeychainAccessibility.first_unlock_this_device,
      ),
    );
    return _storage!;
  }

  // ==================== Token Management ====================

  /// Save access and refresh tokens
  static Future<void> saveTokens({
    required String accessToken,
    String? refreshToken,
  }) async {
    await _instance.write(
      key: StorageKeys.accessToken,
      value: accessToken,
    );
    
    if (refreshToken != null) {
      await _instance.write(
        key: StorageKeys.refreshToken,
        value: refreshToken,
      );
    }
  }

  /// Get access token
  static Future<String?> getAccessToken() async {
    return await _instance.read(key: StorageKeys.accessToken);
  }

  /// Get refresh token
  static Future<String?> getRefreshToken() async {
    return await _instance.read(key: StorageKeys.refreshToken);
  }

  /// Clear all tokens
  static Future<void> clearTokens() async {
    await _instance.delete(key: StorageKeys.accessToken);
    await _instance.delete(key: StorageKeys.refreshToken);
  }

  /// Check if user has tokens (is logged in)
  static Future<bool> hasTokens() async {
    final token = await getAccessToken();
    return token != null && token.isNotEmpty;
  }

  // ==================== User Data ====================

  /// Save user ID
  static Future<void> saveUserId(String userId) async {
    await _instance.write(key: StorageKeys.userId, value: userId);
  }

  /// Get user ID
  static Future<String?> getUserId() async {
    return await _instance.read(key: StorageKeys.userId);
  }

  /// Save user data as JSON string
  static Future<void> saveUserData(String userJson) async {
    await _instance.write(key: StorageKeys.userData, value: userJson);
  }

  /// Get user data JSON string
  static Future<String?> getUserData() async {
    return await _instance.read(key: StorageKeys.userData);
  }

  /// Clear user data
  static Future<void> clearUserData() async {
    await _instance.delete(key: StorageKeys.userId);
    await _instance.delete(key: StorageKeys.userData);
  }

  // ==================== Generic Methods ====================

  /// Write a value
  static Future<void> write({
    required String key,
    required String value,
  }) async {
    await _instance.write(key: key, value: value);
  }

  /// Read a value
  static Future<String?> read({required String key}) async {
    return await _instance.read(key: key);
  }

  /// Delete a value
  static Future<void> delete({required String key}) async {
    await _instance.delete(key: key);
  }

  /// Delete all values
  static Future<void> deleteAll() async {
    await _instance.deleteAll();
  }

  /// Check if key exists
  static Future<bool> containsKey({required String key}) async {
    return await _instance.containsKey(key: key);
  }

  /// Get all keys
  static Future<Map<String, String>> readAll() async {
    return await _instance.readAll();
  }
}
