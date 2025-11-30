# Utils

Utility classes and helper functions for common operations.

## 📁 Files

```
utils/
├── app_initializer.dart    # App startup initialization
├── debouncer.dart          # Debounce function calls
├── typedefs.dart           # Common type definitions
└── validators.dart         # Input validation
```

---

## 🚀 App Initializer

Handles all app initialization before `runApp()`.

### Usage

```dart
// main.dart
void main() async {
  await AppInitializer.init();
  runApp(
    ProviderScope(
      observers: [RiverpodLogger()],
      child: const App(),
    ),
  );
}
```

### What Gets Initialized

1. Flutter bindings
2. Logging system
3. System UI preferences (orientation, status bar)
4. Dependency injection
5. Database (Hive)
6. Any other required services

### Testing Initialization

```dart
// For widget tests
void main() {
  setUpAll(() async {
    await AppInitializer.initForTest();
  });

  testWidgets('my test', (tester) async {
    // Test code
  });
}
```

---

## ⏱️ Debouncer

Prevents rapid function calls by waiting for a pause in activity.

### Basic Usage

```dart
final debouncer = Debouncer(milliseconds: 500);

// In search field
TextField(
  onChanged: (value) {
    debouncer.run(() {
      searchProducts(value);
    });
  },
)
```

### Cancel Pending

```dart
// Cancel any pending call
debouncer.cancel();
```

### Dispose

```dart
@override
void dispose() {
  debouncer.dispose();
  super.dispose();
}
```

### Common Use Cases

| Use Case | Delay |
|----------|-------|
| Search input | 300-500ms |
| Form validation | 300ms |
| Scroll events | 100ms |
| Window resize | 200ms |
| Button press (prevent double tap) | 300ms |

### Example: Search with Loading

```dart
class SearchPage extends StatefulWidget {
  @override
  _SearchPageState createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final _debouncer = Debouncer(milliseconds: 500);
  final _controller = TextEditingController();
  bool _isSearching = false;
  List<Product> _results = [];

  @override
  void dispose() {
    _debouncer.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    setState(() => _isSearching = true);
    
    _debouncer.run(() async {
      final results = await ProductApi.search(query);
      setState(() {
        _results = results;
        _isSearching = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: _controller,
          onChanged: _onSearchChanged,
          decoration: InputDecoration(
            hintText: 'Search products...',
            suffixIcon: _isSearching 
                ? CircularProgressIndicator()
                : Icon(Icons.search),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: _results.length,
            itemBuilder: (_, i) => ProductTile(_results[i]),
          ),
        ),
      ],
    );
  }
}
```

---

## ✅ Validators

Input validation for forms.

### Available Validators

```dart
// Email
Validators.email('test@example.com')     // null (valid)
Validators.email('invalid')              // 'Invalid email address'

// Required
Validators.required('value')             // null (valid)
Validators.required('')                  // 'This field is required'
Validators.required(null)                // 'This field is required'

// Password
Validators.password('Weak')              // 'Password must be at least 8 characters'
Validators.password('WeakPass')          // 'Password must contain at least one number'
Validators.password('StrongPass123')     // null (valid)

// Strong password
Validators.strongPassword('Pass123!')    // null (valid)
// Requires: 8+ chars, uppercase, lowercase, number, special char

// Phone
Validators.phone('+1234567890')          // null (valid)
Validators.phone('123')                  // 'Invalid phone number'

// Min length
Validators.minLength(3)('ab')            // 'Must be at least 3 characters'
Validators.minLength(3)('abc')           // null (valid)

// Max length
Validators.maxLength(10)('hello')        // null (valid)
Validators.maxLength(3)('hello')         // 'Must be at most 3 characters'

// Numeric
Validators.numeric('123')                // null (valid)
Validators.numeric('12.5')               // null (valid)
Validators.numeric('abc')                // 'Must be a number'

// URL
Validators.url('https://example.com')    // null (valid)
Validators.url('not a url')              // 'Invalid URL'

// Match
Validators.match('abc')('abc')           // null (valid)
Validators.match('abc')('xyz')           // 'Values do not match'

// Custom regex
Validators.pattern(
  r'^[A-Z]{3}$',
  message: 'Must be 3 uppercase letters',
)('ABC')                                 // null (valid)
```

### Using in Forms

```dart
Form(
  child: Column(
    children: [
      TextFormField(
        decoration: InputDecoration(labelText: 'Email'),
        validator: Validators.email,
        keyboardType: TextInputType.emailAddress,
      ),
      TextFormField(
        decoration: InputDecoration(labelText: 'Password'),
        validator: Validators.password,
        obscureText: true,
      ),
      TextFormField(
        decoration: InputDecoration(labelText: 'Confirm Password'),
        validator: (value) => Validators.match(_passwordController.text)(value),
        obscureText: true,
      ),
    ],
  ),
)
```

### Combining Validators

```dart
String? validateUsername(String? value) {
  return Validators.required(value) ??
      Validators.minLength(3)(value) ??
      Validators.maxLength(20)(value) ??
      Validators.pattern(
        r'^[a-zA-Z0-9_]+$',
        message: 'Only letters, numbers, and underscores allowed',
      )(value);
}

// Usage
TextFormField(
  validator: validateUsername,
)
```

---

## 📝 Type Definitions

Common type aliases for cleaner code.

```dart
// Function types
typedef VoidCallback = void Function();
typedef ValueChanged<T> = void Function(T value);
typedef AsyncCallback = Future<void> Function();
typedef AsyncValueGetter<T> = Future<T> Function();

// JSON types
typedef JsonMap = Map<String, dynamic>;
typedef JsonList = List<dynamic>;

// Either shortcuts
typedef EitherFailure<T> = Either<Failure, T>;
typedef FutureEither<T> = Future<Either<Failure, T>>;

// Usage
FutureEither<User> getUser(String id) async {
  return ErrorHandler.handleAsync(() => api.getUser(id));
}
```

---

## 📝 Best Practices

1. **Dispose resources** - Always dispose debouncers and controllers
2. **Use form validators** - Consistent validation across app
3. **Initialize early** - Call `AppInitializer.init()` before anything else
4. **Type safety** - Use typedefs for cleaner signatures
5. **Test validators** - Easy to unit test
