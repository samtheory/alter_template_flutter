# Database

Local database setup using Hive CE with secure token storage.

## 📁 Files

```
database/
└── database_service.dart    # Hive initialization and token storage
```

---

## 🗄️ Database Service

Hive CE configuration with Flutter Secure Storage for sensitive data.

### Initialization

```dart
import 'package:alter_template_flutter/core/core.dart';

// Initialize in app startup
await DatabaseService.init();
```

This is called automatically in `AppInitializer.init()`.

### What Gets Initialized

1. **Hive database** - For general local storage
2. **Secure storage** - For tokens and sensitive data
3. **Type adapters** - For custom object serialization

---

## 🔐 Token Storage

Secure token management using `flutter_secure_storage`.

### Save Tokens

```dart
await TokenStorage.saveTokens(
  accessToken: 'eyJhbGciOiJIUzI1NiIs...',
  refreshToken: 'dGhpcyBpcyBhIHJlZnJl...',
);
```

### Read Tokens

```dart
final accessToken = await TokenStorage.accessToken;
final refreshToken = await TokenStorage.refreshToken;

// Check if tokens exist
if (await TokenStorage.hasTokens) {
  // User is likely authenticated
}
```

### Clear Tokens

```dart
// On logout
await TokenStorage.clearTokens();
```

---

## 📦 Using Hive for Data

### Define a Model

```dart
import 'package:hive_ce/hive.dart';

part 'user_cache.g.dart';

@HiveType(typeId: 0)
class UserCache {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String email;

  @HiveField(3)
  final DateTime cachedAt;

  UserCache({
    required this.id,
    required this.name,
    required this.email,
    required this.cachedAt,
  });
}
```

### Register Adapter

```dart
// In database_service.dart
static Future<void> init() async {
  await Hive.initFlutter();
  
  // Register adapters
  Hive.registerAdapter(UserCacheAdapter());
  
  // Open boxes
  await Hive.openBox<UserCache>('users');
}
```

### CRUD Operations

```dart
class UserCacheService {
  static Box<UserCache> get _box => Hive.box<UserCache>('users');

  // Create/Update
  static Future<void> saveUser(UserCache user) async {
    await _box.put(user.id, user);
  }

  // Read
  static UserCache? getUser(String id) {
    return _box.get(id);
  }

  // Read all
  static List<UserCache> getAllUsers() {
    return _box.values.toList();
  }

  // Delete
  static Future<void> deleteUser(String id) async {
    await _box.delete(id);
  }

  // Clear all
  static Future<void> clearAll() async {
    await _box.clear();
  }

  // Watch for changes
  static Stream<BoxEvent> watchUser(String id) {
    return _box.watch(key: id);
  }
}
```

---

## 💾 Caching Patterns

### Cache-First Strategy

```dart
class CachedUserRepository {
  final UserApi _api;
  final UserCacheService _cache;

  Future<User> getUser(String id) async {
    // Try cache first
    final cached = _cache.getUser(id);
    if (cached != null && !_isExpired(cached.cachedAt)) {
      return cached.toUser();
    }

    // Fetch from API
    final user = await _api.getUser(id);
    
    // Cache the result
    await _cache.saveUser(UserCache.fromUser(user));
    
    return user;
  }

  bool _isExpired(DateTime cachedAt) {
    return DateTime.now().difference(cachedAt) > Duration(hours: 1);
  }
}
```

### Network-First with Fallback

```dart
Future<User> getUser(String id) async {
  try {
    // Try network first
    final user = await _api.getUser(id);
    await _cache.saveUser(UserCache.fromUser(user));
    return user;
  } catch (e) {
    // Fallback to cache
    final cached = _cache.getUser(id);
    if (cached != null) {
      return cached.toUser();
    }
    rethrow;
  }
}
```

---

## 🔄 Migrations

### Version Check

```dart
static Future<void> init() async {
  await Hive.initFlutter();
  
  final versionBox = await Hive.openBox('app_meta');
  final currentVersion = versionBox.get('db_version', defaultValue: 0);
  
  if (currentVersion < 1) {
    await _migrateToV1();
    await versionBox.put('db_version', 1);
  }
  
  if (currentVersion < 2) {
    await _migrateToV2();
    await versionBox.put('db_version', 2);
  }
}

static Future<void> _migrateToV1() async {
  // Migration logic
}
```

---

## 🧹 Cleanup

### Clear All Data

```dart
// On logout or data reset
static Future<void> clearAllData() async {
  await TokenStorage.clearTokens();
  await Hive.deleteFromDisk();
}
```

### Clear Specific Box

```dart
await Hive.box<UserCache>('users').clear();
```

---

## 📝 Best Practices

1. **Use secure storage for tokens** - Never store tokens in plain Hive
2. **Register adapters early** - Before opening boxes
3. **Close boxes on dispose** - `await Hive.close()`
4. **Handle null values** - Box.get() can return null
5. **Use type IDs carefully** - Never change existing typeIds
6. **Cache expiration** - Always check if cached data is stale
