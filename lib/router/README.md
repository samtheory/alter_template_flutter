# Router

Type-safe routing using go_router with code generation.

## 📁 Files

```
router/
├── app_router.dart           # GoRouter configuration
├── router.dart               # Barrel export
├── router_notifier.dart      # Auth state listener
├── router_notifier.g.dart    # Generated
├── routes.dart               # Route definitions
└── routes.g.dart             # Generated type-safe routes
```

---

## 🗺️ Route Structure

```
/splash              → SplashPage (initial)
/login               → LoginPage
/register            → RegisterPage  
/forgot-password     → ForgotPasswordPage
/home                → HomePage (protected)
/profile             → ProfilePage (protected)
/settings            → SettingsPage (protected)
/dev                 → DevPage (debug only)
  └── /dev/services  → DevServicesPage
```

---

## 🚀 Quick Start

### Navigate to Routes

```dart
import 'package:go_router/go_router.dart';

// Using path strings
context.go('/home');
context.push('/profile');
context.pop();

// Using route constants
context.go(AppRoutes.home);
context.push(AppRoutes.profile);
```

### Type-Safe Navigation

```dart
// Using generated route classes
const HomeRoute().go(context);
const ProfileRoute().push(context);

// With parameters
const ProductRoute(id: '123').go(context);
const SearchRoute(query: 'flutter').push(context);
```

---

## 🔐 Authentication Flow

### How It Works

1. `AuthNotifier` listens to auth state changes
2. When auth state changes, router is notified via `Listenable`
3. `redirect` function checks auth for each navigation
4. Protected routes redirect to login if not authenticated

### Redirect Logic

```dart
String? redirect(BuildContext context, GoRouterState state) {
  final isAuthenticated = _isAuth;
  final isAuthRoute = ['/login', '/register', '/forgot-password']
      .contains(state.matchedLocation);

  // Not authenticated + trying to access protected route
  if (!isAuthenticated && !isAuthRoute) {
    return '/login?from=${state.matchedLocation}';
  }

  // Authenticated + on auth routes
  if (isAuthenticated && isAuthRoute) {
    return '/home';
  }

  return null; // No redirect
}
```

### After Login

```dart
void onLoginSuccess(BuildContext context) {
  // Check if there's a return path
  final from = GoRouterState.of(context).uri.queryParameters['from'];
  
  if (from != null) {
    context.go(from); // Go back to original destination
  } else {
    context.go(AppRoutes.home); // Default to home
  }
}
```

---

## 📝 Adding New Routes

### 1. Define the Route

```dart
// routes.dart

/// Product detail route
@TypedGoRoute<ProductRoute>(
  path: '/products/:id',
  routes: [
    TypedGoRoute<ProductReviewsRoute>(path: 'reviews'),
  ],
)
@immutable
class ProductRoute extends GoRouteData with $ProductRoute {
  const ProductRoute({required this.id});

  final String id;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ProductPage(id: id);
  }
}

@immutable
class ProductReviewsRoute extends GoRouteData with $ProductReviewsRoute {
  const ProductReviewsRoute({required this.id});

  final String id;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ProductReviewsPage(productId: id);
  }
}
```

### 2. Add to App Routes List

```dart
// routes.dart
@TypedGoRoute<SplashRoute>(path: AppRoutes.splash)
@TypedGoRoute<ProductRoute>(path: '/products/:id')  // Add here
// ... other routes
```

### 3. Run Code Generation

```bash
flutter pub run build_runner build
```

### 4. Use the Route

```dart
// Navigate to product
const ProductRoute(id: '123').go(context);

// Navigate to reviews
const ProductReviewsRoute(id: '123').push(context);
```

---

## 🔀 Route Types

### Basic Route

```dart
@TypedGoRoute<SettingsRoute>(path: '/settings')
class SettingsRoute extends GoRouteData with $SettingsRoute {
  const SettingsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SettingsPage();
  }
}
```

### Route with Path Parameters

```dart
@TypedGoRoute<UserRoute>(path: '/users/:userId')
class UserRoute extends GoRouteData with $UserRoute {
  const UserRoute({required this.userId});

  final String userId;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return UserPage(userId: userId);
  }
}

// Usage
const UserRoute(userId: '123').go(context);
// Navigates to /users/123
```

### Route with Query Parameters

```dart
@TypedGoRoute<SearchRoute>(path: '/search')
class SearchRoute extends GoRouteData with $SearchRoute {
  const SearchRoute({this.query, this.category});

  final String? query;
  final String? category;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return SearchPage(query: query, category: category);
  }
}

// Usage
const SearchRoute(query: 'flutter', category: 'tutorials').go(context);
// Navigates to /search?query=flutter&category=tutorials
```

### Nested Routes

```dart
@TypedGoRoute<SettingsRoute>(
  path: '/settings',
  routes: [
    TypedGoRoute<ProfileSettingsRoute>(path: 'profile'),
    TypedGoRoute<NotificationSettingsRoute>(path: 'notifications'),
    TypedGoRoute<SecuritySettingsRoute>(path: 'security'),
  ],
)
class SettingsRoute extends GoRouteData with $SettingsRoute {
  // ...
}

// Usage
const ProfileSettingsRoute().go(context);     // /settings/profile
const NotificationSettingsRoute().go(context); // /settings/notifications
```

---

## 🛡️ Route Guards

### Protect Routes

```dart
class AdminRoute extends GoRouteData with $AdminRoute {
  const AdminRoute();

  @override
  FutureOr<String?> redirect(BuildContext context, GoRouterState state) async {
    final user = await getUser();
    if (!user.isAdmin) {
      return '/unauthorized';
    }
    return null;
  }

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const AdminPage();
  }
}
```

### Feature Flag Guard

```dart
class BetaFeatureRoute extends GoRouteData with $BetaFeatureRoute {
  @override
  FutureOr<String?> redirect(BuildContext context, GoRouterState state) {
    if (!FeatureFlags.betaEnabled) {
      return '/coming-soon';
    }
    return null;
  }
}
```

---

## 📱 Deep Linking

### Configuration

Deep links are automatically handled by go_router. Configure in:

**Android** (`android/app/src/main/AndroidManifest.xml`):
```xml
<intent-filter>
  <action android:name="android.intent.action.VIEW" />
  <category android:name="android.intent.category.DEFAULT" />
  <category android:name="android.intent.category.BROWSABLE" />
  <data android:scheme="myapp" android:host="example.com" />
</intent-filter>
```

**iOS** (`ios/Runner/Info.plist`):
```xml
<key>CFBundleURLTypes</key>
<array>
  <dict>
    <key>CFBundleURLSchemes</key>
    <array>
      <string>myapp</string>
    </array>
  </dict>
</array>
```

### Handle Deep Links

```dart
// myapp://example.com/products/123
// Automatically navigates to ProductRoute(id: '123')
```

---

## 🧪 Testing Routes

```dart
testWidgets('navigates to profile', (tester) async {
  await tester.pumpWidget(
    ProviderScope(
      child: MaterialApp.router(
        routerConfig: testRouter,
      ),
    ),
  );

  // Navigate
  const ProfileRoute().go(tester.element(find.byType(MaterialApp)));

  await tester.pumpAndSettle();

  expect(find.byType(ProfilePage), findsOneWidget);
});
```

---

## 📝 Best Practices

1. **Use type-safe routes** - Always use generated route classes
2. **Centralize route constants** - Use `AppRoutes` class for paths
3. **Handle auth properly** - Use `redirect` for protected routes
4. **Deep link support** - Design routes to be deep-linkable
5. **Keep routes flat** - Avoid deeply nested routes when possible
6. **Document parameters** - Add docs to route classes
