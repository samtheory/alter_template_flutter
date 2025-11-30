# Core Module

The core module contains all shared functionality, utilities, and infrastructure code used across the entire application.

## 📁 Directory Structure

```
core/
├── config/          # App configuration and environment settings
├── constants/       # Global constants and magic values
├── database/        # Local database setup (Hive)
├── error/           # Error handling, failures, and exceptions
├── extensions/      # Dart/Flutter extension methods
├── gen/             # Generated code (flutter_gen assets)
├── logging/         # Logging utilities (Logger, Talker, Riverpod)
├── network/         # HTTP client, interceptors, API handling
├── providers/       # Global Riverpod providers
├── responsive/      # Responsive design utilities
├── services/        # Core services (storage, overlay, permissions)
├── theme/           # App theming with FlexColorScheme
└── utils/           # Utility classes and helpers
```

## 🔧 Quick Start

Import the entire core module:

```dart
import 'package:alter_template_flutter/core/core.dart';
```

This exports all core functionality through a single barrel file.

## 📦 Modules Overview

### Config
Environment and app configuration using `envied` for compile-time safety.

```dart
// Access environment variables
final baseUrl = Env.baseUrl;
final isDev = Env.isDevelopment;

// Configure dependencies
configureDependencies(InjectableEnvironment.dev);
```

### Constants
Centralized constants for API endpoints, storage keys, and app settings.

```dart
// API endpoints
ApiConstants.login     // '/auth/login'
ApiConstants.users     // '/users'

// Storage keys
StorageKeys.accessToken
StorageKeys.userData
```

### Database
Hive database setup with secure token storage.

```dart
// Initialize
await DatabaseService.init();

// Token operations
await TokenStorage.saveTokens(access: '...', refresh: '...');
final hasTokens = await TokenStorage.hasTokens;
```

### Error Handling
Functional error handling with Either pattern using fpdart.

```dart
// Handle async operations
final result = await ErrorHandler.handleAsync(() async {
  return await api.fetchUser();
});

result.fold(
  (failure) => showError(failure.message),
  (user) => showUser(user),
);
```

### Extensions
Useful extension methods on common types.

```dart
// String extensions
'hello world'.capitalize        // 'Hello world'
'helloWorld'.toSnakeCase        // 'hello_world'
'test@email.com'.isValidEmail   // true

// Date extensions
DateTime.now().isToday          // true
DateTime.now().formatted        // 'Jan 1, 2024'

// Context extensions
context.showSnackBar('Message');
context.screenWidth;
```

### Logging
Comprehensive logging with multiple backends.

```dart
AppLogger.info('User logged in');
AppLogger.error('Failed to fetch', error: e, stackTrace: st);
AppLogger.warning('Token expiring soon');
```

### Network
Dio HTTP client with interceptors.

```dart
// Use configured client
final dio = ApiClient.instance;
final response = await dio.get('/users');

// Auth interceptor handles:
// - Adding bearer token
// - Token refresh on 401
// - Logout on refresh failure
```

### Providers
Global Riverpod providers for common functionality.

```dart
// Connectivity
final isOnline = ref.watch(connectivityProvider);

// Permissions
final cameraStatus = await ref.read(cameraPermissionProvider.future);
await ref.read(permissionNotifierProvider.notifier).requestCamera();
```

### Services
Core application services.

```dart
// Overlay service (toast, modal, bottomsheet from anywhere)
OverlayService.showToast('Success!');
OverlayService.showModal(child: MyDialog());

// Storage service
await StorageService.saveAccessToken('token');
final token = await StorageService.getAccessToken();

// Permission service
final granted = await PermissionService.requestCamera();
```

### Theme
FlexColorScheme theming with dark mode support.

```dart
// Watch theme mode
final themeMode = ref.watch(themeModeProvider);

// Toggle theme
ref.read(themeModeProvider.notifier).setThemeMode(ThemeMode.dark);
ref.read(themeModeProvider.notifier).toggle();
```

### Utils
Utility classes and helpers.

```dart
// Validation
Validators.isValidEmail('test@email.com');
Validators.isStrongPassword('MyPass123!');

// Debouncing
final debouncer = Debouncer(milliseconds: 500);
debouncer.run(() => search(query));

// App initialization
await AppInitializer.init();
```

## 🏗️ Architecture

This core module follows **Clean Architecture** principles:

1. **Independence** - Core has no dependencies on features
2. **Reusability** - All utilities can be used across features
3. **Testability** - Pure functions and dependency injection
4. **Single Responsibility** - Each module has one clear purpose

## 📝 Best Practices

1. **Import via barrel file**: Always use `core.dart` for imports
2. **Use providers**: Prefer Riverpod providers over singletons
3. **Handle errors functionally**: Use `Either<Failure, T>` pattern
4. **Log appropriately**: Use correct log levels
5. **Validate inputs**: Use Validators class for consistency
