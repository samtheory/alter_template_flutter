# Error Handling

Functional error handling with typed failures and exceptions.

## 📁 Files

```
error/
├── error_handler.dart    # Central error handling utilities
├── exceptions.dart       # Exception types for data layer
└── failures.dart         # Failure types for domain layer
```

---

## 🎯 Concepts

### Exceptions vs Failures

| Type | Layer | Purpose |
|------|-------|---------|
| **Exception** | Data | Thrown when something goes wrong |
| **Failure** | Domain | Returned to represent error states |

The data layer throws exceptions, ErrorHandler catches them and converts to failures.

---

## ⚠️ Exceptions

Used in the data layer for API and local storage errors.

```dart
// Base exception
abstract class AppException implements Exception {
  final String message;
  final int? code;
  const AppException({required this.message, this.code});
}

// Specific exceptions
class ServerException extends AppException {
  const ServerException({required super.message, super.code});
}

class NetworkException extends AppException {
  const NetworkException({super.message = 'No internet connection'});
}

class CacheException extends AppException {
  const CacheException({required super.message});
}

class AuthException extends AppException {
  const AuthException({required super.message, super.code});
}

class ValidationException extends AppException {
  final Map<String, List<String>>? errors;
  const ValidationException({
    required super.message,
    this.errors,
  });
}

class PermissionException extends AppException {
  const PermissionException({required super.message});
}
```

### Throwing Exceptions

```dart
// In data source
Future<UserDto> getUser(String id) async {
  final response = await dio.get('/users/$id');
  
  if (response.statusCode == 404) {
    throw ServerException(message: 'User not found', code: 404);
  }
  
  return UserDto.fromJson(response.data);
}
```

---

## 🔴 Failures

Used in the domain layer to represent error states functionally.

```dart
// Base failure
abstract class Failure extends Equatable {
  final String message;
  final int? code;
  final dynamic data;

  const Failure({
    required this.message,
    this.code,
    this.data,
  });

  @override
  List<Object?> get props => [message, code, data];
}

// Specific failures
class ServerFailure extends Failure {
  const ServerFailure({required super.message, super.code, super.data});
}

class NetworkFailure extends Failure {
  const NetworkFailure({super.message = 'No internet connection'});
}

class CacheFailure extends Failure {
  const CacheFailure({required super.message});
}

class AuthFailure extends Failure {
  const AuthFailure({required super.message, super.code});
}

class ValidationFailure extends Failure {
  final Map<String, List<String>>? errors;
  const ValidationFailure({required super.message, this.errors});
}

class PermissionFailure extends Failure {
  const PermissionFailure({required super.message});
}

class UnknownFailure extends Failure {
  const UnknownFailure({required super.message, super.data});
}
```

---

## 🛠️ Error Handler

Central utility for handling errors and converting exceptions to failures.

### Basic Usage

```dart
import 'package:alter_template_flutter/core/core.dart';

// Wrap async operations
final result = await ErrorHandler.handleAsync(() async {
  return await api.getUser(id);
});

// Handle the result
result.fold(
  (failure) => showError(failure.message),
  (user) => showUser(user),
);
```

### With fpdart Either

```dart
// Repository method
Future<Either<Failure, User>> getUser(String id) async {
  return ErrorHandler.handleAsync(() async {
    final dto = await _api.getUser(id);
    return dto.toDomain();
  });
}

// Usage in provider
@riverpod
class UserNotifier extends _$UserNotifier {
  Future<void> loadUser(String id) async {
    state = const AsyncLoading();
    
    final result = await ref.read(userRepositoryProvider).getUser(id);
    
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (user) => AsyncData(user),
    );
  }
}
```

### Error Mapping

ErrorHandler automatically maps:

| Source | Result |
|--------|--------|
| `DioException` (timeout) | `NetworkFailure` |
| `DioException` (bad response) | `ServerFailure` |
| `ServerException` | `ServerFailure` |
| `NetworkException` | `NetworkFailure` |
| `AuthException` | `AuthFailure` |
| `ValidationException` | `ValidationFailure` |
| `CacheException` | `CacheFailure` |
| Any other exception | `UnknownFailure` |

---

## 📱 UI Error Handling

### Pattern 1: AsyncValue with Riverpod

```dart
class UserPage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userState = ref.watch(userProvider);

    return userState.when(
      data: (user) => UserView(user: user),
      loading: () => LoadingView(),
      error: (error, stack) {
        if (error is AuthFailure) {
          return UnauthorizedView();
        }
        if (error is NetworkFailure) {
          return OfflineView(
            onRetry: () => ref.refresh(userProvider),
          );
        }
        return ErrorView(
          message: error is Failure ? error.message : 'Unknown error',
          onRetry: () => ref.refresh(userProvider),
        );
      },
    );
  }
}
```

### Pattern 2: Show Toast on Error

```dart
Future<void> submitForm() async {
  final result = await repository.submit(data);
  
  result.fold(
    (failure) {
      if (failure is ValidationFailure) {
        _showValidationErrors(failure.errors);
      } else {
        OverlayService.showError(failure.message);
      }
    },
    (success) {
      OverlayService.showSuccess('Submitted successfully!');
      context.pop();
    },
  );
}
```

### Pattern 3: Error Boundary

```dart
class ErrorBoundary extends StatefulWidget {
  final Widget child;
  final Widget Function(Object error, StackTrace? stack) fallback;

  @override
  State<ErrorBoundary> createState() => _ErrorBoundaryState();
}

class _ErrorBoundaryState extends State<ErrorBoundary> {
  Object? _error;
  StackTrace? _stack;

  @override
  void initState() {
    super.initState();
    FlutterError.onError = (details) {
      setState(() {
        _error = details.exception;
        _stack = details.stack;
      });
    };
  }

  @override
  Widget build(BuildContext context) {
    if (_error != null) {
      return widget.fallback(_error!, _stack);
    }
    return widget.child;
  }
}
```

---

## 🔍 Checking Failure Types

```dart
result.fold(
  (failure) {
    // Check specific failure type
    switch (failure) {
      case AuthFailure():
        navigateToLogin();
      case NetworkFailure():
        showOfflineMode();
      case ValidationFailure(errors: final errors):
        showFieldErrors(errors);
      case ServerFailure(code: 404):
        showNotFound();
      default:
        showGenericError(failure.message);
    }
  },
  (data) => handleSuccess(data),
);
```

---

## 📝 Best Practices

1. **Never throw in domain layer** - Return `Either<Failure, T>`
2. **Use ErrorHandler consistently** - Don't catch exceptions manually
3. **Specific failures over generic** - Use `ValidationFailure` not `ServerFailure`
4. **Include error codes** - Helps with debugging and specific handling
5. **User-friendly messages** - Failures should have readable messages
6. **Log errors** - ErrorHandler logs automatically
7. **Handle all cases** - Always provide fallback for unknown errors
