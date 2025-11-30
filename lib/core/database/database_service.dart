import 'package:flutter/foundation.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

import '../logging/app_logger.dart';
import '../services/storage_service.dart';

/// Database service using Hive CE (Community Edition)
/// 
/// Hive is a fast, lightweight NoSQL database for Flutter.
/// 
/// ## Setup
/// 1. Define models with HiveType annotations:
/// ```dart
/// @HiveType(typeId: 0)
/// class User extends HiveObject {
///   @HiveField(0)
///   late String id;
///   
///   @HiveField(1)
///   late String name;
///   
///   @HiveField(2)
///   late String email;
/// }
/// ```
/// 
/// 2. Generate adapters:
/// ```bash
/// dart run build_runner build
/// ```
/// 
/// 3. Register adapters in DatabaseService.init()
/// 
/// ## Usage
/// ```dart
/// // Open a box
/// final box = await Hive.openBox<User>('users');
/// 
/// // Write data
/// await box.put('user1', user);
/// // or
/// await box.add(user);
/// 
/// // Read data
/// final user = box.get('user1');
/// final allUsers = box.values.toList();
/// 
/// // Query with filtering
/// final admins = box.values.where((u) => u.role == 'admin').toList();
/// 
/// // Watch changes
/// box.watch().listen((event) {
///   // Handle changes
/// });
/// 
/// // Delete data
/// await box.delete('user1');
/// await box.clear(); // Clear all
/// ```
class DatabaseService {
  DatabaseService._();

  static bool _initialized = false;

  /// Check if database is initialized
  static bool get isInitialized => _initialized;

  /// Initialize database
  /// 
  /// Add your adapters here:
  /// ```dart
  /// static Future<void> init() async {
  ///   await Hive.initFlutter();
  ///   
  ///   // Register adapters
  ///   Hive.registerAdapter(UserAdapter());
  ///   Hive.registerAdapter(ProductAdapter());
  ///   
  ///   // Open boxes
  ///   await Hive.openBox<User>('users');
  ///   await Hive.openBox<Product>('products');
  /// }
  /// ```
  static Future<void> init() async {
    if (_initialized) {
      AppLogger.warning('Database already initialized');
      return;
    }

    try {
      AppLogger.info('Initializing database...');

      // Initialize Hive
      if (kIsWeb) {
        await Hive.initFlutter();
      } else {
        final dir = await getApplicationDocumentsDirectory();
        await Hive.initFlutter(dir.path);
      }

      // Register adapters here
      // Hive.registerAdapter(UserAdapter());
      // Hive.registerAdapter(ProductAdapter());

      // Open common boxes
      await Hive.openBox('settings');
      await Hive.openBox('cache');

      _initialized = true;
      AppLogger.info('Database initialized successfully');
    } catch (e, stackTrace) {
      AppLogger.error(
        'Failed to initialize database',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Get a box by name
  static Box<T> box<T>(String name) {
    return Hive.box<T>(name);
  }

  /// Open a box
  static Future<Box<T>> openBox<T>(String name) async {
    if (Hive.isBoxOpen(name)) {
      return Hive.box<T>(name);
    }
    return await Hive.openBox<T>(name);
  }

  /// Close a box
  static Future<void> closeBox(String name) async {
    if (Hive.isBoxOpen(name)) {
      await Hive.box(name).close();
    }
  }

  /// Close database
  static Future<void> close() async {
    await Hive.close();
    _initialized = false;
    AppLogger.info('Database closed');
  }

  /// Clear all data (useful for logout)
  static Future<void> clearAll() async {
    // Clear all open boxes
    for (final boxName in ['settings', 'cache']) {
      if (Hive.isBoxOpen(boxName)) {
        await Hive.box(boxName).clear();
      }
    }

    // Also clear secure storage
    await StorageService.deleteAll();

    AppLogger.info('All database data cleared');
  }

  /// Delete a box
  static Future<void> deleteBox(String name) async {
    await Hive.deleteBoxFromDisk(name);
    AppLogger.info('Box $name deleted');
  }
}

/// Token storage using secure storage
/// 
/// For sensitive data like tokens, use FlutterSecureStorage
/// instead of Hive for better security.
/// 
/// ## Usage
/// ```dart
/// // Save tokens after login
/// await TokenStorage.saveTokens(
///   accessToken: response.accessToken,
///   refreshToken: response.refreshToken,
/// );
/// 
/// // Get access token for API calls
/// final token = await TokenStorage.accessToken;
/// 
/// // Clear tokens on logout
/// await TokenStorage.clear();
/// ```
class TokenStorage {
  TokenStorage._();

  /// Save tokens
  static Future<void> saveTokens({
    required String accessToken,
    String? refreshToken,
  }) async {
    await StorageService.saveTokens(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
  }

  /// Get access token
  static Future<String?> get accessToken async {
    return await StorageService.getAccessToken();
  }

  /// Get refresh token
  static Future<String?> get refreshToken async {
    return await StorageService.getRefreshToken();
  }

  /// Check if tokens exist
  static Future<bool> get hasTokens async {
    return await StorageService.hasTokens();
  }

  /// Clear tokens
  static Future<void> clear() async {
    await StorageService.clearTokens();
  }
}
