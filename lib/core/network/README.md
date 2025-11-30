# Network

HTTP client configuration with Dio, interceptors for auth and error handling, and Retrofit API client setup.

## 📁 Files

```
network/
├── api_client.dart                    # Dio singleton configuration
├── network_info.dart                  # Network connectivity checker
└── interceptors/
    ├── auth_interceptor.dart          # Token management & refresh
    └── error_interceptor.dart         # Global error transformation
```

---

## 🌐 ApiClient

Configured Dio HTTP client singleton with all interceptors.

### Usage

```dart
import 'package:alter_template_flutter/core/core.dart';

// Get the configured Dio instance
final dio = ApiClient.instance;

// Make requests
final response = await dio.get('/users');
final user = await dio.post('/users', data: {'name': 'John'});

// Reset on logout (clears interceptor state)
ApiClient.reset();

// Set logout callback
ApiClient.setOnLogout(() {
  // Navigate to login, clear state, etc.
  ref.read(authProvider.notifier).logout();
});
```

### Configuration

The client is pre-configured with:

| Setting | Value |
|---------|-------|
| Base URL | From `AppConfig.apiBaseUrl` |
| Connect Timeout | 30 seconds |
| Receive Timeout | 30 seconds |
| Content-Type | `application/json` |

### Interceptors Order

1. **AuthInterceptor** - Adds bearer token, handles 401
2. **ErrorInterceptor** - Transforms errors to exceptions
3. **PrettyDioLogger** - Logs requests in debug mode

---

## 🔐 AuthInterceptor

Handles authentication automatically for all requests.

### Features

#### 1. Automatic Token Injection

```dart
// Token is automatically added to all non-public requests
// Before: GET /users
// After:  GET /users
//         Authorization: Bearer eyJhbGciOiJIUzI1NiIs...
```

#### 2. Token Refresh Flow

```
Request fails with 401
        ↓
Get refresh token from storage
        ↓
Call POST /auth/refresh-token
        ↓
    ┌───┴───┐
    ↓       ↓
Success   Failure (400/401/403)
    ↓       ↓
Save new  Trigger logout
tokens    callback
    ↓
Retry original request
```

#### 3. Request Queuing

During token refresh, subsequent 401 requests are queued and retried after refresh completes.

### Public Endpoints

These endpoints skip auth token:

```dart
const publicEndpoints = [
  '/auth/login',
  '/auth/register',
  '/auth/forgot-password',
];
```

### Logout Handling

When refresh token fails with 400, 401, or 403:

```dart
ApiClient.setOnLogout(() {
  // Clear user state
  ref.invalidate(userProvider);
  
  // Navigate to login
  context.go('/login');
  
  // Show message
  OverlayService.showInfo('Session expired. Please login again.');
});
```

---

## ⚠️ ErrorInterceptor

Transforms Dio errors into typed exceptions.

### Error Mapping

| Dio Error Type | Exception | Description |
|----------------|-----------|-------------|
| `connectionTimeout` | `NetworkException` | Server took too long to connect |
| `sendTimeout` | `NetworkException` | Request took too long to send |
| `receiveTimeout` | `NetworkException` | Response took too long |
| `badResponse` | `ServerException` | Server returned error (4xx/5xx) |
| `cancel` | `ServerException` | Request was cancelled |
| `unknown` + SocketException | `NetworkException` | No internet connection |

### HTTP Status Codes

| Code | Exception | Typical Cause |
|------|-----------|---------------|
| 400 | `ValidationException` | Invalid request data |
| 401 | `AuthException` | Not authenticated |
| 403 | `AuthException` | Not authorized |
| 404 | `ServerException` | Resource not found |
| 422 | `ValidationException` | Validation failed |
| 500 | `ServerException` | Server error |

### Usage with ErrorHandler

```dart
final result = await ErrorHandler.handleAsync(() async {
  return await ApiClient.instance.get('/users');
});

result.fold(
  (failure) {
    // Typed failures from interceptor
    if (failure is NetworkFailure) {
      showNoInternetDialog();
    } else if (failure is AuthFailure) {
      navigateToLogin();
    } else if (failure is ValidationFailure) {
      showValidationErrors(failure.errors);
    } else {
      showGenericError(failure.message);
    }
  },
  (response) => handleSuccess(response),
);
```

---

## 🔍 NetworkInfo

Check internet connectivity beyond just network presence.

### Usage

```dart
import 'package:alter_template_flutter/core/core.dart';

// Check if internet is reachable
final hasInternet = await NetworkInfo.isConnected;

// Use with dependency injection
final networkInfo = getIt<NetworkInfo>();
if (await networkInfo.isConnected) {
  fetchDataFromServer();
} else {
  loadFromCache();
}
```

### How It Works

1. Checks if device has network connection
2. Pings a reliable server to verify internet access
3. Returns `true` only if both pass

---

## 🏗️ Creating API Clients with Retrofit

### 1. Define the API Interface

```dart
// lib/features/user/data/datasources/user_api.dart
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'user_api.g.dart';

@RestApi()
abstract class UserApi {
  factory UserApi(Dio dio, {String baseUrl}) = _UserApi;

  @GET('/users')
  Future<List<UserDto>> getUsers();

  @GET('/users/{id}')
  Future<UserDto> getUser(@Path('id') String id);

  @POST('/users')
  Future<UserDto> createUser(@Body() CreateUserDto dto);

  @PUT('/users/{id}')
  Future<UserDto> updateUser(
    @Path('id') String id,
    @Body() UpdateUserDto dto,
  );

  @DELETE('/users/{id}')
  Future<void> deleteUser(@Path('id') String id);

  @POST('/users/{id}/avatar')
  @MultiPart()
  Future<UserDto> uploadAvatar(
    @Path('id') String id,
    @Part(name: 'file') File file,
  );
}
```

### 2. Register with Injectable

```dart
@module
abstract class ApiModule {
  @lazySingleton
  UserApi userApi(Dio dio) => UserApi(dio);
}
```

### 3. Run Code Generation

```bash
flutter pub run build_runner build
```

### 4. Use in Repository

```dart
class UserRepositoryImpl implements UserRepository {
  final UserApi _api;

  UserRepositoryImpl(this._api);

  @override
  Future<Either<Failure, User>> getUser(String id) async {
    return ErrorHandler.handleAsync(() async {
      final dto = await _api.getUser(id);
      return dto.toDomain();
    });
  }
}
```

---

## 📝 Best Practices

1. **Always use ErrorHandler** - Wrap API calls for consistent error handling
2. **Don't catch DioException directly** - Let interceptors transform them
3. **Use Retrofit for type safety** - Generate API clients
4. **Log appropriately** - PrettyDioLogger handles debug logging
5. **Reset on logout** - Call `ApiClient.reset()` to clear state

## 🧪 Testing

```dart
// Mock the Dio client
final mockDio = MockDio();
when(() => mockDio.get('/users')).thenAnswer(
  (_) async => Response(
    data: [{'id': '1', 'name': 'John'}],
    statusCode: 200,
    requestOptions: RequestOptions(path: '/users'),
  ),
);

// Test error handling
when(() => mockDio.get('/users')).thenThrow(
  DioException(
    type: DioExceptionType.connectionTimeout,
    requestOptions: RequestOptions(path: '/users'),
  ),
);

final result = await repository.getUsers();
expect(result.isLeft(), true);
expect(result.getLeft(), isA<NetworkFailure>());
```
