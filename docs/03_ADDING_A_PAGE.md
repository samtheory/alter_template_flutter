# ➕ Adding a Page

Learn to create a new page in 5 minutes.

---

## The Simple Way (Beginner)

### Step 1: Create the Page File

Create `lib/app/pages/about/about_page.dart`:

```dart
import 'package:flutter/material.dart';

/// Route: /about
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About'),
      ),
      body: const Center(
        child: Text('This is my new page!'),
      ),
    );
  }
}
```

### Step 2: Export in Barrel File

Open `lib/app/pages/pages.dart` and add:

```dart
export 'about/about_page.dart';
```

### Step 3: Add a Route

Open `lib/router/routes.dart` and add:

```dart
// 1. Add the route constant
class AppRoutes {
  // ... existing routes
  static const about = '/about';  // Add this
}

// 2. Add the route class (at bottom of file)
@TypedGoRoute<AboutRoute>(path: '/about')
class AboutRoute extends GoRouteData with $AboutRoute {
  const AboutRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const AboutPage();
  }
}
```

### Step 4: Generate Code

```bash
dart run build_runner build --delete-conflicting-outputs
```

### Step 5: Navigate to It

From any page:

```dart
// Option 1: Using path
context.go('/about');

// Option 2: Using constant (recommended)
context.go(AppRoutes.about);

// Option 3: Using type-safe route
const AboutRoute().go(context);
```

---

## Page with State (Riverpod)

For pages that need to load data or have state:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AboutPage extends ConsumerWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Access providers with ref.watch()
    final themeMode = ref.watch(themeModeProvider);
    
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: Center(
        child: Text('Theme: ${themeMode.name}'),
      ),
    );
  }
}
```

Key differences:
- Extends `ConsumerWidget` instead of `StatelessWidget`
- Has `WidgetRef ref` parameter in build
- Use `ref.watch()` to read state

---

## Page with Form (StatefulWidget)

For pages with text fields or complex state:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ContactPage extends ConsumerStatefulWidget {
  const ContactPage({super.key});

  @override
  ConsumerState<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends ConsumerState<ContactPage> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contact')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: TextField(
          controller: _controller,
          decoration: const InputDecoration(
            labelText: 'Your message',
          ),
        ),
      ),
    );
  }
}
```

---

## Cheat Sheet

| Page Type | Extend | Use When |
|-----------|--------|----------|
| `StatelessWidget` | No state | Static content |
| `ConsumerWidget` | Needs providers | Reading shared state |
| `ConsumerStatefulWidget` | Complex local state | Forms, animations |

---

## Quick Template

Copy this for a new page:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MyNewPage extends ConsumerWidget {
  const MyNewPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My New Page'),
      ),
      body: const Center(
        child: Text('Hello!'),
      ),
    );
  }
}
```

---

**Next:** [04_NAVIGATION.md](./04_NAVIGATION.md) →
