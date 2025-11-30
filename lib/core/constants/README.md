# Constants

Centralized constants for consistent values across the application.

## 📁 Files

```
constants/
├── api_constants.dart     # API endpoints and headers
├── app_constants.dart     # General app constants
└── storage_keys.dart      # Storage key names
```

---

## 🌐 API Constants

API endpoint paths and header keys.

```dart
abstract class ApiConstants {
  // Base paths
  static const String api = '/api';
  static const String v1 = '/v1';

  // Auth endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh-token';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';

  // User endpoints
  static const String users = '/users';
  static const String profile = '/users/profile';
  static const String updateProfile = '/users/profile';
  
  // Headers
  static const String authorization = 'Authorization';
  static const String bearer = 'Bearer';
  static const String contentType = 'Content-Type';
  static const String applicationJson = 'application/json';
}
```

### Usage

```dart
// In Retrofit API
@POST(ApiConstants.login)
Future<UserDto> login(@Body() LoginRequest request);

// In auth interceptor
options.headers[ApiConstants.authorization] = 
    '${ApiConstants.bearer} $token';
```

---

## 📱 App Constants

General application constants.

```dart
abstract class AppConstants {
  // App info
  static const String appName = 'My App';
  static const String appVersion = '1.0.0';

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Timeouts
  static const Duration splashDuration = Duration(seconds: 2);
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration debounceDuration = Duration(milliseconds: 500);

  // Validation
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 128;
  static const int maxNameLength = 100;

  // Cache
  static const Duration cacheMaxAge = Duration(hours: 24);
  static const int maxCacheSize = 100; // items
}
```

### Usage

```dart
// Pagination
Future<List<Product>> getProducts({int page = 1}) {
  return api.getProducts(
    page: page,
    limit: AppConstants.defaultPageSize,
  );
}

// Debouncing
final debouncer = Debouncer(
  milliseconds: AppConstants.debounceDuration.inMilliseconds,
);

// Validation
if (password.length < AppConstants.minPasswordLength) {
  return 'Password must be at least ${AppConstants.minPasswordLength} characters';
}
```

---

## 🔑 Storage Keys

Keys for secure storage and preferences.

```dart
abstract class StorageKeys {
  // Authentication
  static const String accessToken = 'access_token';
  static const String refreshToken = 'refresh_token';
  static const String tokenExpiry = 'token_expiry';

  // User
  static const String userId = 'user_id';
  static const String userData = 'user_data';

  // Preferences
  static const String themeMode = 'theme_mode';
  static const String locale = 'locale';
  static const String onboardingComplete = 'onboarding_complete';
  static const String notificationsEnabled = 'notifications_enabled';

  // Cache
  static const String lastSync = 'last_sync';
  static const String cacheVersion = 'cache_version';
}
```

### Usage

```dart
// With StorageService
await StorageService.write(
  key: StorageKeys.accessToken,
  value: token,
);

final token = await StorageService.read(key: StorageKeys.accessToken);

// With SharedPreferences
final prefs = await SharedPreferences.getInstance();
await prefs.setBool(StorageKeys.onboardingComplete, true);
```

---

## 🆕 Adding New Constants

### 1. Choose the Right File

| Type | File |
|------|------|
| API endpoints, headers | `api_constants.dart` |
| App settings, limits, durations | `app_constants.dart` |
| Storage/preference keys | `storage_keys.dart` |

### 2. Add the Constant

```dart
// api_constants.dart
abstract class ApiConstants {
  // ... existing constants
  
  // New endpoint
  static const String products = '/products';
  static const String productDetails = '/products/{id}';
}
```

### 3. Use Consistently

```dart
// Always use constants, never hardcode strings
// ❌ Bad
await storage.write(key: 'access_token', value: token);

// ✅ Good
await storage.write(key: StorageKeys.accessToken, value: token);
```

---

## 📝 Best Practices

1. **Use abstract classes** - Prevents instantiation
2. **Group logically** - Related constants together
3. **Document values** - Add comments for non-obvious constants
4. **Avoid magic numbers** - All numbers should be named constants
5. **Type safety** - Use `Duration` instead of raw milliseconds
