import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../config/env.dart';
import '../config/injectable_config.dart';
import '../logging/app_logger.dart';
import '../database/database_service.dart';

/// App initializer
/// 
/// Handles all app initialization tasks before runApp().
/// 
/// ## Usage
/// ```dart
/// void main() async {
///   await AppInitializer.init();
///   runApp(const MyApp());
/// }
/// ```
class AppInitializer {
  AppInitializer._();

  /// Initialize all app dependencies
  static Future<void> init() async {
    // Ensure Flutter bindings are initialized
    WidgetsFlutterBinding.ensureInitialized();

    // Initialize logging first
    AppLogger.initialize();
    AppLogger.info('Starting app initialization...');

    try {
      // Set preferred orientations
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);

      // Set system UI overlay style
      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
          systemNavigationBarColor: Colors.white,
          systemNavigationBarIconBrightness: Brightness.dark,
        ),
      );

      // Configure dependencies
      configureDependencies(_getEnvironment());

      // Initialize database
      await DatabaseService.init();

      AppLogger.info('App initialization completed successfully');
    } catch (e, stackTrace) {
      AppLogger.fatal(
        'App initialization failed',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Get environment based on configuration
  static String _getEnvironment() {
    if (Env.isDevelopment) {
      return InjectableEnvironment.dev;
    } else if (Env.isStaging) {
      return InjectableEnvironment.staging;
    } else {
      return InjectableEnvironment.prod;
    }
  }

  /// Initialize for testing
  static Future<void> initForTest() async {
    WidgetsFlutterBinding.ensureInitialized();
    
    configureDependencies(InjectableEnvironment.test);
  }
}
