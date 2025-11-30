import 'package:envied/envied.dart';

part 'env.g.dart';

/// Environment configuration using envied
/// 
/// This class reads environment variables from .env files at compile time.
/// The values are obfuscated for security.
/// 
/// ## Setup
/// 1. Create `.env` file in the project root
/// 2. Add your environment variables
/// 3. Run `dart run build_runner build`
/// 
/// ## Example .env file:
/// ```
/// BASE_URL=https://api.example.com
/// API_KEY=your-api-key
/// ENVIRONMENT=development
/// ```
@Envied(path: '.env', obfuscate: true)
abstract class Env {
  @EnviedField(varName: 'BASE_URL', defaultValue: 'https://api.example.com')
  static String baseUrl = _Env.baseUrl;

  @EnviedField(varName: 'API_KEY', defaultValue: '')
  static String apiKey = _Env.apiKey;

  @EnviedField(varName: 'ENVIRONMENT', defaultValue: 'development')
  static String environment = _Env.environment;

  // Computed properties
  static bool get isDevelopment => environment == 'development';
  static bool get isStaging => environment == 'staging';
  static bool get isProduction => environment == 'production';
  static bool get isDebug => isDevelopment || isStaging;
}
