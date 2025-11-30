# Extensions

Dart extension methods for common operations on built-in types.

## 📁 Files

```
extensions/
├── async_value_extensions.dart   # Riverpod AsyncValue helpers
├── context_extensions.dart       # BuildContext shortcuts
├── date_extensions.dart          # DateTime utilities
└── string_extensions.dart        # String manipulation
```

---

## 📝 String Extensions

Comprehensive string utilities.

### Transformation

```dart
// Capitalize
'hello'.capitalize           // 'Hello'
'hello world'.titleCase      // 'Hello World'

// Case conversion
'helloWorld'.toSnakeCase     // 'hello_world'
'hello_world'.toCamelCase    // 'helloWorld'
'helloWorld'.toKebabCase     // 'hello-world'

// Other
'hello'.reversed             // 'olleh'
```

### Validation

```dart
// Email
'test@email.com'.isValidEmail    // true
'invalid'.isValidEmail           // false

// Phone
'+1234567890'.isValidPhone       // true

// URL
'https://example.com'.isValidUrl // true

// Content type
'12345'.isNumeric                // true
'abcde'.isAlpha                  // true
'abc123'.isAlphanumeric          // true
```

### Utilities

```dart
// Truncate
'Hello World'.truncate(5)              // 'Hello...'
'Hello World'.truncate(5, suffix: '…') // 'Hello…'

// Whitespace
'  hello  world  '.removeWhitespace    // 'helloworld'
'   '.isBlank                          // true
'hello'.isNotBlank                     // true

// Masking (for sensitive data)
'1234567890'.mask(visibleChars: 4)     // '******7890'

// Initials
'John Doe'.initials                    // 'JD'
'John'.initials                        // 'J'

// Parsing
'123'.toIntOrNull()                    // 123
'12.5'.toDoubleOrNull()                // 12.5
'abc'.toIntOrNull()                    // null
```

### Nullable String

```dart
String? name = null;

name.isNullOrEmpty      // true
name.isNullOrBlank      // true
name.orDefault('Guest') // 'Guest'
```

---

## 📅 Date Extensions

DateTime utilities and formatting.

### Comparison

```dart
final now = DateTime.now();

now.isToday          // true
now.isYesterday      // false
now.isTomorrow       // false
now.isThisWeek       // true
now.isThisMonth      // true
now.isThisYear       // true

// Compare dates (ignoring time)
date1.isSameDay(date2)
```

### Formatting

```dart
final date = DateTime(2024, 1, 15, 14, 30);

date.formatted             // 'Jan 15, 2024'
date.formattedWithTime     // 'Jan 15, 2024 2:30 PM'
date.timeOnly              // '2:30 PM'
date.dateOnly              // '01/15/2024'
date.monthYear             // 'January 2024'
date.dayMonth              // '15 Jan'
date.iso8601               // '2024-01-15T14:30:00.000'

// Relative
date.relative              // 'Today', 'Yesterday', '2 days ago', etc.
date.timeAgo               // '5 minutes ago', '2 hours ago', etc.
```

### Manipulation

```dart
final date = DateTime.now();

date.startOfDay            // DateTime with 00:00:00
date.endOfDay              // DateTime with 23:59:59
date.startOfWeek           // Monday of this week
date.endOfWeek             // Sunday of this week
date.startOfMonth          // First day of month
date.endOfMonth            // Last day of month

// Add/subtract
date.addDays(5)
date.subtractDays(3)
date.addMonths(2)
date.addYears(1)
```

### Utilities

```dart
date.daysInMonth           // 28, 29, 30, or 31
date.isLeapYear            // true/false
date.weekOfYear            // 1-52
date.dayOfYear             // 1-366
date.age                   // Years since date (for birthdays)
```

---

## 🎨 Context Extensions

BuildContext shortcuts for common operations.

### Theme Access

```dart
// Colors
context.primaryColor
context.backgroundColor
context.errorColor
context.surfaceColor

// Text styles
context.displayLarge
context.headlineMedium
context.bodyLarge
context.labelSmall

// Full theme
context.theme
context.colorScheme
context.textTheme
```

### Screen Dimensions

```dart
context.screenWidth        // MediaQuery.of(context).size.width
context.screenHeight       // MediaQuery.of(context).size.height
context.screenSize         // Size object

// Safe areas
context.topPadding         // Status bar height
context.bottomPadding      // Navigation bar height
context.viewInsets         // Keyboard height

// Orientation
context.isPortrait
context.isLandscape
```

### Navigation

```dart
// Basic navigation
context.push(route)
context.pop()
context.popUntil(predicate)
context.pushReplacement(route)

// Named routes
context.pushNamed('/home')
context.pushReplacementNamed('/login')
```

### Dialogs & Overlays

```dart
// Snackbar
context.showSnackBar('Message');
context.showSnackBar(
  'Error occurred',
  isError: true,
  action: SnackBarAction(label: 'Retry', onPressed: retry),
);

// Dialogs
await context.showConfirmDialog(
  title: 'Delete?',
  message: 'This cannot be undone.',
);

// Bottom sheet
context.showBottomSheet(child: MyWidget());

// Keyboard
context.hideKeyboard();
```

### Focus

```dart
context.unfocus()          // Remove focus from current field
context.requestFocus(node) // Focus specific node
```

---

## ⚡ AsyncValue Extensions

Riverpod AsyncValue helpers.

### State Checks

```dart
final state = ref.watch(userProvider);

state.isLoading            // true if AsyncLoading
state.hasData              // true if AsyncData
state.hasError             // true if AsyncError
state.isRefreshing         // true if refreshing with existing data
```

### Value Access

```dart
// Get value or null
final user = state.valueOrNull;

// Get value or default
final user = state.valueOrDefault(User.guest());

// Map only data
state.mapData((user) => Text(user.name));
```

### Error Handling

```dart
// Get error message
final message = state.errorMessage; // User-friendly message

// Check error type
if (state.isNetworkError) {
  showOfflineMessage();
}
if (state.isAuthError) {
  navigateToLogin();
}
```

### Widget Builders

```dart
// Simplified when
state.whenWidget(
  data: (user) => UserCard(user),
  loading: () => Shimmer(),
  error: (e) => ErrorText(e.toString()),
);

// With retry
state.whenWidgetWithRetry(
  data: (user) => UserCard(user),
  onRetry: () => ref.refresh(userProvider),
);
```

---

## 🆕 Adding New Extensions

### Example: List Extensions

```dart
// lib/core/extensions/list_extensions.dart
extension ListExtension<T> on List<T> {
  /// Get element at index or null
  T? getOrNull(int index) {
    if (index < 0 || index >= length) return null;
    return this[index];
  }

  /// Remove duplicates
  List<T> get unique => toSet().toList();

  /// Split into chunks
  List<List<T>> chunk(int size) {
    return [
      for (var i = 0; i < length; i += size)
        sublist(i, (i + size).clamp(0, length))
    ];
  }

  /// Find or null
  T? firstWhereOrNull(bool Function(T) test) {
    for (final element in this) {
      if (test(element)) return element;
    }
    return null;
  }
}
```

### Export in core.dart

```dart
export 'extensions/list_extensions.dart';
```

---

## 📝 Best Practices

1. **Keep extensions focused** - One file per type
2. **Document with examples** - Show usage in dartdoc
3. **Handle edge cases** - Empty strings, null values
4. **Use meaningful names** - `isValidEmail` not `checkEmail`
5. **Export via barrel** - Add to `core.dart`
6. **Write tests** - Extensions are easy to test
