# 📦 State Management

How to manage state with Riverpod.

---

## Quick Reference

| Provider Type | Use Case | Rebuilds |
|---------------|----------|----------|
| `Provider` | Computed values | When dependencies change |
| `FutureProvider` | Async data | When fetching |
| `StreamProvider` | Real-time data | On new values |
| `NotifierProvider` | Complex state with actions | When state changes |
| `AsyncNotifierProvider` | Async state with actions | When state changes |

---

## Basic Concepts

### 1. Providers (Read-Only Values)

For simple computed or constant values:

```dart
@riverpod
String greeting(ref) {
  return 'Hello, World!';
}

// Usage
final message = ref.watch(greetingProvider);
```

### 2. FutureProviders (Async Data)

For one-time async data fetching:

```dart
@riverpod
Future<User> currentUser(ref) async {
  final repo = getIt<UserRepository>();
  return repo.getCurrentUser();
}

// Usage
final userAsync = ref.watch(currentUserProvider);

userAsync.when(
  data: (user) => Text(user.name),
  loading: () => CircularProgressIndicator(),
  error: (e, s) => Text('Error: $e'),
);
```

### 3. Notifiers (Mutable State)

For state that changes:

```dart
@riverpod
class Counter extends _$Counter {
  @override
  int build() => 0;  // Initial value

  void increment() => state++;
  void decrement() => state--;
  void reset() => state = 0;
}

// Usage
final count = ref.watch(counterProvider);
ref.read(counterProvider.notifier).increment();
```

### 4. AsyncNotifiers (Async Mutable State)

For async state that changes:

```dart
@riverpod
class TodoList extends _$TodoList {
  @override
  Future<List<Todo>> build() async {
    return _fetchTodos();
  }

  Future<List<Todo>> _fetchTodos() async {
    final repo = getIt<TodoRepository>();
    return repo.getAll();
  }

  Future<void> addTodo(String title) async {
    state = const AsyncLoading();
    final repo = getIt<TodoRepository>();
    await repo.create(title);
    state = AsyncData(await _fetchTodos());
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
  }
}
```

---

## Watching vs Reading

### Watch - Rebuilds on Change

```dart
// Widget rebuilds when counter changes
final count = ref.watch(counterProvider);
```

### Read - One-Time Access

```dart
// For actions, not rebuilding
onPressed: () {
  ref.read(counterProvider.notifier).increment();
}
```

### Listen - Side Effects

```dart
// For showing toasts, navigation, etc.
ref.listen(authProvider, (previous, next) {
  if (next == null) {
    context.go('/login');
  }
});
```

---

## Provider Parameters

### Family - Parameterized Providers

```dart
@riverpod
Future<User> user(ref, String userId) async {
  final repo = getIt<UserRepository>();
  return repo.getUser(userId);
}

// Usage
final user = ref.watch(userProvider('123'));
```

---

## Combining Providers

### Depend on Another Provider

```dart
@riverpod
String userGreeting(ref) {
  final user = ref.watch(currentUserProvider).valueOrNull;
  if (user == null) return 'Hello, Guest!';
  return 'Hello, ${user.name}!';
}
```

### Chain Async Providers

```dart
@riverpod
Future<UserProfile> userProfile(ref) async {
  final user = await ref.watch(currentUserProvider.future);
  final repo = getIt<ProfileRepository>();
  return repo.getProfile(user.id);
}
```

---

## Common Patterns

### Loading States

```dart
class UserPage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(currentUserProvider);

    return userAsync.when(
      data: (user) => UserDetails(user: user),
      loading: () => const LoadingSpinner(),
      error: (error, stack) => ErrorMessage(error: error),
    );
  }
}
```

### Optimistic Updates

```dart
Future<void> toggleComplete(Todo todo) async {
  // Optimistic update
  final currentList = state.valueOrNull ?? [];
  final updatedList = currentList.map((t) {
    if (t.id == todo.id) {
      return t.copyWith(completed: !t.completed);
    }
    return t;
  }).toList();
  
  state = AsyncData(updatedList);

  // Actual API call
  try {
    await repo.update(todo.id, completed: !todo.completed);
  } catch (e) {
    // Revert on error
    state = AsyncData(currentList);
    rethrow;
  }
}
```

### Refreshing Data

```dart
// Method 1: Invalidate
ref.invalidate(todosProvider);

// Method 2: Refresh
ref.refresh(todosProvider);

// Method 3: From notifier
ref.read(todoListProvider.notifier).refresh();
```

### Pull to Refresh

```dart
RefreshIndicator(
  onRefresh: () => ref.refresh(todosProvider.future),
  child: ListView(...),
)
```

---

## State in This Template

### Auth State

```dart
// Check if logged in
final isLoggedIn = ref.watch(authProvider);

// Login
ref.read(authProvider.notifier).login(email, password);

// Logout
ref.read(authProvider.notifier).logout();
```

### Theme State

```dart
// Get current theme mode
final themeMode = ref.watch(themeModeProvider);

// Change theme
ref.read(themeModeProvider.notifier).setTheme(ThemeMode.dark);
ref.read(themeModeProvider.notifier).toggleTheme();
```

---

## Provider Scopes

### Override for Testing

```dart
void main() {
  testWidgets('shows user name', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          currentUserProvider.overrideWith(
            (ref) => User(name: 'Test User'),
          ),
        ],
        child: const MyApp(),
      ),
    );
  });
}
```

---

## Common Mistakes

### ❌ Watch in Callbacks

```dart
// Bad - will throw error
onPressed: () {
  final count = ref.watch(counterProvider);  // Wrong!
}
```

### ✅ Read in Callbacks

```dart
// Good
onPressed: () {
  final count = ref.read(counterProvider);  // Correct!
  ref.read(counterProvider.notifier).increment();
}
```

### ❌ Create Providers Inside Widgets

```dart
// Bad
class MyWidget extends ConsumerWidget {
  final myProvider = Provider((ref) => 'value');  // Wrong!
}
```

### ✅ Define Providers at Top Level

```dart
// Good - at file level
@riverpod
String myValue(ref) => 'value';

class MyWidget extends ConsumerWidget { ... }
```

---

## Code Generation

After creating providers, run:

```bash
dart run build_runner build --delete-conflicting-outputs
```

Or watch for changes:

```bash
dart run build_runner watch --delete-conflicting-outputs
```

---

**Next:** [06_BEST_PRACTICES.md](./06_BEST_PRACTICES.md) →
