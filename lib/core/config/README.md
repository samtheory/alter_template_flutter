# Configuration

Environment and app configuration with compile-time safety.

## 📁 Files

```
config/
├── app_config.dart              # Runtime app configuration
├── env.dart                     # Environment variables (envied)
├── env.g.dart                   # Generated
├── injectable_config.dart       # Dependency injection setup
└── injectable_config.config.dart # Generated
```

---

## 🌍 Environment Variables

Using `envied` for compile-time environment variable access.

### Setup

1. Create `.env` file in project root:

```env
BASE_URL=https://api.example.com
API_KEY=your_api_key_here
ENVIRONMENT=development
```

2. Environment variables are defined in `env.dart`:

```dart
@Envied(path: '.env')
abstract class Env {
  @EnviedField(varName: 'BASE_URL')
  static const String baseUrl = _Env.baseUrl;

  @EnviedField(varName: 'API_KEY', obfuscate: true)
  static const String apiKey = _Env.apiKey;

  @EnviedField(varName: 'ENVIRONMENT', defaultValue: 'production')
  static const String environment = _Env.environment;

  // Helper getters
  static bool get isDevelopment => environment == 'development';
  static bool get isStaging => environment == 'staging';
  static bool get isProduction => environment == 'production';
}
```

3. Generate the code:

```bash
flutter pub run build_runner build
```

### Usage

```dart
import 'package:alter_template_flutter/core/core.dart';

// Access environment values
final apiUrl = Env.baseUrl;
final key = Env.apiKey;

// Check environment
if (Env.isDevelopment) {
  enableDebugMode();
}
```

### Multiple Environments

Create multiple env files:

```
.env.development
.env.staging
.env.production
```

Update `env.dart`:

```dart
@Envied(path: '.env.development')  // Change per environment
abstract class Env {
  // ...
}
```

---

## ⚙️ App Configuration

Runtime configuration values in `app_config.dart`.

### Available Settings

| Setting | Default | Description |
|---------|---------|-------------|
| `apiBaseUrl` | From Env | API base URL |
| `connectTimeout` | 30000ms | HTTP connect timeout |
| `receiveTimeout` | 30000ms | HTTP receive timeout |
| `enableLogging` | true (dev) | Enable request logging |
| `cacheEnabled` | true | Enable response caching |

### Usage

```dart
import 'package:alter_template_flutter/core/core.dart';

// Access configuration
final timeout = AppConfig.connectTimeout;
final shouldLog = AppConfig.enableLogging;

// In Dio setup
final dio = Dio(BaseOptions(
  baseUrl: AppConfig.apiBaseUrl,
  connectTimeout: Duration(milliseconds: AppConfig.connectTimeout),
));
```

---

## 💉 Dependency Injection

Using `get_it` with `injectable` for type-safe DI.

### Setup

```dart
// injectable_config.dart
final getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init',
  preferRelativeImports: true,
  asExtension: true,
)
void configureDependencies(String environment) {
  getIt.init(environment: environment);
}
```

### Initialize

```dart
// main.dart or app_initializer.dart
void main() async {
  configureDependencies(InjectableEnvironment.dev);
  runApp(MyApp());
}
```

### Registering Dependencies

```dart
// Register singleton
@lazySingleton
class AnalyticsService {
  void trackEvent(String name) { /* ... */ }
}

// Register with interface
@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  // ...
}

// Register factory (new instance each time)
@injectable
class SearchUseCase {
  final ProductRepository _repository;
  SearchUseCase(this._repository);
}

// Environment-specific registration
@dev
@LazySingleton(as: AuthRepository)
class MockAuthRepository implements AuthRepository {
  // Mock implementation for development
}

@prod
@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  // Real implementation for production
}
```

### Accessing Dependencies

```dart
// Get instance
final analytics = getIt<AnalyticsService>();
analytics.trackEvent('button_clicked');

// In Riverpod providers
@riverpod
AuthRepository authRepository(Ref ref) {
  return getIt<AuthRepository>();
}
```

### Modules for External Dependencies

```dart
@module
abstract class NetworkModule {
  @lazySingleton
  Dio dio() => ApiClient.instance;

  @lazySingleton
  NetworkInfo networkInfo(InternetConnectionChecker checker) =>
      NetworkInfoImpl(checker);
}
```

---

## 🔧 Environment Types

```dart
abstract class InjectableEnvironment {
  static const String dev = 'dev';
  static const String staging = 'staging';
  static const String prod = 'prod';
  static const String test = 'test';
}
```

### Usage by Environment

```dart
void main() async {
  // Determine environment
  const env = String.fromEnvironment('ENV', defaultValue: 'dev');
  
  final injEnv = switch (env) {
    'prod' => InjectableEnvironment.prod,
    'staging' => InjectableEnvironment.staging,
    _ => InjectableEnvironment.dev,
  };
  
  configureDependencies(injEnv);
  runApp(MyApp());
}
```

Build with environment:

```bash
flutter run --dart-define=ENV=prod
flutter build apk --dart-define=ENV=prod
```

---

## 📝 Best Practices

1. **Never commit `.env`** - Add to `.gitignore`
2. **Obfuscate secrets** - Use `obfuscate: true` for API keys
3. **Use interfaces** - Register implementations against interfaces
4. **Environment-specific** - Use `@dev`, `@prod` annotations
5. **Lazy singletons** - Prefer `@lazySingleton` over `@singleton`
