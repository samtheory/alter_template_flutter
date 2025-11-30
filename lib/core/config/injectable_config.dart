import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'injectable_config.config.dart';

/// Global service locator instance
final getIt = GetIt.instance;

/// Initialize dependency injection
/// 
/// This function configures all injectable dependencies.
/// Call this during app initialization.
/// 
/// ## Usage
/// ```dart
/// await configureDependencies(Environment.dev);
/// ```
@InjectableInit(
  initializerName: 'init',
  preferRelativeImports: true,
  asExtension: true,
)
void configureDependencies(String environment) {
  getIt.init(environment: environment);
}

/// Injectable environment constants
/// 
/// Use these when registering environment-specific dependencies
abstract class InjectableEnvironment {
  static const String dev = 'dev';
  static const String staging = 'staging';
  static const String prod = 'prod';
  static const String test = 'test';
}
