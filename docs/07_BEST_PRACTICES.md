# ✅ Best Practices

Summary of patterns and anti-patterns.

---

## Project Structure

### ✅ Do

- Keep features isolated
- Use barrel files (`feature.dart`)
- Follow naming conventions
- Put shared code in `core/`

### ❌ Don't

- Import between features directly
- Mix presentation and domain logic
- Put business logic in widgets

---

## Dependency Injection

### ✅ Do

```dart
// Use interfaces
abstract class UserRepository {
  Future<User> getUser(String id);
}

// Injectable implementation
@LazySingleton(as: UserRepository)
class UserRepositoryImpl implements UserRepository { ... }

// Get via getIt
final repo = getIt<UserRepository>();
```

### ❌ Don't

```dart
// Direct instantiation
final repo = UserRepositoryImpl();
```

---

## State Management

### ✅ Do

```dart
// Watch for UI updates
final user = ref.watch(userProvider);

// Read for actions
ref.read(counterProvider.notifier).increment();

// Listen for side effects
ref.listen(authProvider, (_, next) {
  if (next == null) context.go('/login');
});
```

### ❌ Don't

```dart
// Watch in callbacks
onPressed: () {
  ref.watch(provider);  // Will crash!
}
```

---

## Navigation

### ✅ Do

```dart
// Use route constants
context.go(AppRoutes.home);

// Or type-safe routes
const HomeRoute().go(context);

// Check mounted after async
await asyncOperation();
if (!mounted) return;
context.go('/home');
```

### ❌ Don't

```dart
// Hard-coded strings everywhere
context.go('/home');

// Navigate without mount check
await asyncOperation();
context.go('/home');  // May crash!
```

---

## API Calls

### ✅ Do

```dart
// Use Either for error handling
Future<Either<Failure, User>> getUser(String id) async {
  try {
    final user = await api.getUser(id);
    return Right(user.toEntity());
  } catch (e) {
    return Left(ServerFailure(e.toString()));
  }
}

// Handle both cases
result.fold(
  (failure) => showError(failure.message),
  (user) => showUser(user),
);
```

### ❌ Don't

```dart
// Throwing exceptions everywhere
Future<User> getUser(String id) async {
  return await api.getUser(id);  // Unhandled errors!
}
```

---

## Error Handling

### ✅ Do

```dart
// Specific failure types
sealed class Failure {
  String get message;
}

class ServerFailure extends Failure { ... }
class NetworkFailure extends Failure { ... }
class CacheFailure extends Failure { ... }

// Pattern match
final message = switch (failure) {
  ServerFailure() => 'Server error',
  NetworkFailure() => 'No connection',
  CacheFailure() => 'Cache error',
};
```

### ❌ Don't

```dart
// Generic catches
try {
  ...
} catch (e) {
  print(e);  // Lost error context!
}
```

---

## Widget Structure

### ✅ Do

```dart
class UserPage extends ConsumerWidget {
  const UserPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: _buildBody(ref),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) { ... }
  
  Widget _buildBody(WidgetRef ref) { ... }
}
```

### ❌ Don't

```dart
// Giant build methods
@override
Widget build(BuildContext context, WidgetRef ref) {
  return Scaffold(
    // 500 lines of nested widgets...
  );
}
```

---

## Code Generation

### ✅ Do

```bash
# After changes, regenerate
dart run build_runner build --delete-conflicting-outputs

# During development, watch
dart run build_runner watch --delete-conflicting-outputs
```

### ❌ Don't

- Manually edit `.g.dart` or `.freezed.dart` files
- Forget to regenerate after changes
- Commit with conflicts in generated files

---

## Testing

### ✅ Do

```dart
// Unit test for logic
test('should return user', () async {
  when(() => mockRepo.getUser('1')).thenAnswer(
    (_) async => Right(testUser),
  );
  
  final result = await useCase.execute('1');
  
  expect(result, Right(testUser));
});

// Widget test for UI
testWidgets('shows loading', (tester) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [userProvider.overrideWith((ref) => const AsyncLoading())],
      child: const UserPage(),
    ),
  );
  
  expect(find.byType(CircularProgressIndicator), findsOneWidget);
});
```

### ❌ Don't

- Skip tests for business logic
- Test implementation details
- Forget async handling in tests

---

## Environment Variables

### ✅ Do

```dart
// Use Envied
@Envied(path: '.env')
abstract class Env {
  @EnviedField(varName: 'API_URL')
  static const String apiUrl = _Env.apiUrl;
}

// Access
final url = Env.apiUrl;
```

### ❌ Don't

```dart
// Hard-coded values
const apiUrl = 'https://api.example.com';

// Committed secrets
const apiKey = 'sk-secret-123';  // Never!
```

---

## Performance

### ✅ Do

- Use `const` constructors
- Use `@riverpod` caching
- Extract widgets to avoid rebuilds
- Use `.select` for partial watching

```dart
// Only rebuild when name changes
final name = ref.watch(
  userProvider.select((user) => user.name),
);
```

### ❌ Don't

- Create objects in build methods
- Watch entire objects for one field
- Forget `const` on stateless widgets

---

## File Organization

### Feature Structure

```
features/
  user/
    data/
      datasources/     ← API/local data sources
      models/          ← DTOs with JSON
      repositories/    ← Implementations
    domain/
      entities/        ← Clean models
      repositories/    ← Interfaces
      usecases/        ← Business logic
    presentation/
      pages/           ← Screens
      providers/       ← State
      widgets/         ← UI components
    user.dart          ← Barrel export
```

---

## Quick Checklist

- [ ] Run `flutter analyze` before committing
- [ ] Run `flutter test` before committing
- [ ] Regenerate code after model changes
- [ ] Check for mounted before navigation
- [ ] Use `const` where possible
- [ ] Handle loading and error states
- [ ] Don't hardcode strings or values
- [ ] Keep widgets small and focused

---

## Resources

- [Flutter Docs](https://docs.flutter.dev/)
- [Riverpod Docs](https://riverpod.dev/)
- [go_router Docs](https://pub.dev/packages/go_router)
- [Freezed Docs](https://pub.dev/packages/freezed)
- [Injectable Docs](https://pub.dev/packages/injectable)

---

**🎉 You're Ready!**

Go build something awesome!
