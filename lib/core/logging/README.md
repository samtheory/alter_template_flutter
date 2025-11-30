# Logging

Comprehensive logging with multiple backends for development and production.

## 📁 Files

```
logging/
├── app_logger.dart        # Main logging facade
└── riverpod_logger.dart   # Riverpod provider observer
```

---

## 📊 AppLogger

Central logging facade using the `logger` package with `talker` integration.

### Log Levels

| Level | Method | Use Case |
|-------|--------|----------|
| Verbose | `AppLogger.verbose()` | Detailed tracing |
| Debug | `AppLogger.debug()` | Development debugging |
| Info | `AppLogger.info()` | Important events |
| Warning | `AppLogger.warning()` | Potential issues |
| Error | `AppLogger.error()` | Recoverable errors |
| Fatal | `AppLogger.fatal()` | Critical failures |

### Basic Usage

```dart
import 'package:alter_template_flutter/core/core.dart';

// Simple messages
AppLogger.info('User logged in');
AppLogger.debug('Fetching user data...');
AppLogger.warning('Token expires in 5 minutes');

// With errors
try {
  await api.fetchData();
} catch (e, stackTrace) {
  AppLogger.error(
    'Failed to fetch data',
    error: e,
    stackTrace: stackTrace,
  );
}

// Fatal errors
AppLogger.fatal(
  'Database corruption detected',
  error: exception,
  stackTrace: stackTrace,
);
```

### Initialization

```dart
// Called in AppInitializer.init()
AppLogger.initialize();
```

### Configuration

```dart
// In app_logger.dart
static void initialize() {
  _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 2,        // Stack trace depth
      errorMethodCount: 8,   // Error stack trace depth
      lineLength: 120,       // Wrap line length
      colors: true,          // Colorful output
      printEmojis: true,     // Fun emojis
      printTime: true,       // Timestamps
    ),
    level: kDebugMode ? Level.verbose : Level.warning,
  );
}
```

---

## 🔄 RiverpodLogger

Logs all Riverpod provider lifecycle events.

### Setup

```dart
// main.dart
void main() {
  runApp(
    ProviderScope(
      observers: [RiverpodLogger()],
      child: const App(),
    ),
  );
}
```

### What Gets Logged

| Event | Log Level | Description |
|-------|-----------|-------------|
| Provider added | Debug | Provider first accessed |
| Provider updated | Debug | State changed |
| Provider disposed | Debug | Provider removed |
| Provider error | Error | Provider threw error |

### Sample Output

```
🔵 [Riverpod] userProvider: created
🟢 [Riverpod] userProvider: User(id: 123, name: John)
🔴 [Riverpod] productsProvider: NetworkFailure(No internet)
⚫ [Riverpod] searchProvider: disposed
```

---

## 📱 Talker Integration

UI-accessible logs with `talker_flutter`.

### View Logs in App

```dart
// Navigate to Talker screen
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => TalkerScreen(talker: AppLogger.talker),
  ),
);

// Or add to dev menu
ListTile(
  title: Text('View Logs'),
  onTap: () => context.push('/dev/logs'),
)
```

### Filter Logs

```dart
// In Talker screen, filter by:
// - Log level (error, warning, info, debug)
// - Search text
// - Time range
```

### Export Logs

```dart
// Share logs for debugging
final logs = AppLogger.talker.history
    .map((log) => '${log.time}: ${log.message}')
    .join('\n');

Share.share(logs);
```

---

## 🌐 Network Logging

API request/response logging with `pretty_dio_logger`.

### Automatic Setup

Logging is automatically configured in `ApiClient`:

```dart
if (kDebugMode && AppConfig.enableLogging) {
  dio.interceptors.add(
    PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: false,
      error: true,
      compact: true,
      maxWidth: 120,
    ),
  );
}
```

### Sample Output

```
╔══════════════════════════════════════════════════════════════
║ Request: POST https://api.example.com/auth/login
╟──────────────────────────────────────────────────────────────
║ Headers:
║  Content-Type: application/json
║  Authorization: Bearer eyJhbG...
╟──────────────────────────────────────────────────────────────
║ Body: {"email":"test@example.com","password":"***"}
╚══════════════════════════════════════════════════════════════

╔══════════════════════════════════════════════════════════════
║ Response: 200 OK (245ms)
╟──────────────────────────────────────────────────────────────
║ Body: {"user":{"id":"123","name":"John"},"token":"eyJ..."}
╚══════════════════════════════════════════════════════════════
```

---

## 🔧 Custom Loggers

### Feature-Specific Logger

```dart
class AuthLogger {
  static void loginAttempt(String email) {
    AppLogger.info('Login attempt: ${email.mask()}');
  }

  static void loginSuccess(String userId) {
    AppLogger.info('Login success: $userId');
  }

  static void loginFailed(String email, Object error) {
    AppLogger.warning(
      'Login failed for ${email.mask()}',
      error: error,
    );
  }

  static void logout(String userId) {
    AppLogger.info('Logout: $userId');
  }
}

// Usage
AuthLogger.loginAttempt(email);
```

### Analytics Logger

```dart
class AnalyticsLogger {
  static void screenView(String screenName) {
    AppLogger.debug('Screen: $screenName');
    // Also send to analytics service
    Analytics.logScreenView(screenName);
  }

  static void event(String name, Map<String, dynamic> params) {
    AppLogger.debug('Event: $name $params');
    Analytics.logEvent(name, params);
  }
}
```

---

## 🚫 Production Considerations

### Disable Verbose Logging

```dart
static void initialize() {
  _logger = Logger(
    level: kDebugMode ? Level.verbose : Level.warning,
    // In production, only log warnings and above
  );
}
```

### Sensitive Data

```dart
// ❌ Bad - logs sensitive data
AppLogger.debug('User token: $accessToken');

// ✅ Good - mask sensitive data
AppLogger.debug('User token: ${accessToken.mask()}');

// ✅ Good - log only metadata
AppLogger.debug('Token refreshed, expires in ${expiresIn}s');
```

### Crash Reporting

```dart
static void error(
  String message, {
  Object? error,
  StackTrace? stackTrace,
}) {
  _logger.e(message, error: error, stackTrace: stackTrace);
  
  // Send to crash reporting in production
  if (!kDebugMode && error != null) {
    FirebaseCrashlytics.instance.recordError(
      error,
      stackTrace,
      reason: message,
    );
  }
}
```

---

## 📝 Best Practices

1. **Use appropriate levels** - Don't log everything as error
2. **Include context** - Log relevant IDs and state
3. **Mask sensitive data** - Never log passwords or tokens
4. **Log at boundaries** - API calls, user actions, state changes
5. **Structured logging** - Use consistent message formats
6. **Performance** - Avoid expensive toString() in production
