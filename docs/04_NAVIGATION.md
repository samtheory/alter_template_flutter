# 🗺️ Navigation

How to move between pages.

---

## The Basics

### Go to a Page (Replace Current)

```dart
context.go('/home');
```
This replaces the current page. Back button won't return.

### Push a Page (Add to Stack)

```dart
context.push('/settings');
```
This adds a page on top. Back button returns to previous.

### Go Back

```dart
context.pop();
```

---

## Three Ways to Navigate

### 1. Path String

```dart
context.go('/home');
context.push('/profile');
```

### 2. Route Constants (Better)

```dart
context.go(AppRoutes.home);
context.push(AppRoutes.profile);
```

### 3. Type-Safe Routes (Best)

```dart
const HomeRoute().go(context);
const ProfileRoute().push(context);
```

---

## All Available Routes

| Constant | Path | Page File | Description |
|----------|------|-----------|-------------|
| `AppRoutes.splash` | `/` | `app/pages/splash/splash_page.dart` | Splash screen |
| `AppRoutes.login` | `/login` | `app/pages/auth/login_page.dart` | Login page |
| `AppRoutes.register` | `/register` | `app/pages/auth/register_page.dart` | Register page |
| `AppRoutes.forgotPassword` | `/forgot-password` | `app/pages/auth/forgot_password_page.dart` | Password reset |
| `AppRoutes.home` | `/home` | `app/pages/home/home_page.dart` | Home screen |
| `AppRoutes.profile` | `/profile` | `app/pages/profile/profile_page.dart` | User profile |
| `AppRoutes.settings` | `/settings` | `app/pages/settings/settings_page.dart` | Settings page |
| `AppRoutes.dev` | `/dev` | `app/pages/dev/dev_page.dart` | Dev tools |
| `AppRoutes.devTheme` | `/dev/theme` | `app/pages/dev/dev_theme_page.dart` | Theme showcase |
| `AppRoutes.devComponents` | `/dev/components` | `app/pages/dev/dev_components_page.dart` | Components |
| `AppRoutes.devNetwork` | `/dev/network` | `app/pages/dev/dev_network_page.dart` | Network test |
| `AppRoutes.devStorage` | `/dev/storage` | `app/pages/dev/dev_storage_page.dart` | Storage test |

> 💡 **Tip:** All pages are in `lib/app/pages/` - check there to see all routes at a glance!

---

## Navigation Patterns

### From Button

```dart
ElevatedButton(
  onPressed: () => context.push(AppRoutes.settings),
  child: const Text('Settings'),
)
```

### From ListTile

```dart
ListTile(
  title: const Text('Profile'),
  onTap: () => context.push(AppRoutes.profile),
)
```

### After Async Operation

```dart
Future<void> _login() async {
  await authService.login(email, password);
  
  if (!mounted) return;  // Important safety check!
  
  context.go(AppRoutes.home);
}
```

---

## Passing Data

### Using Path Parameters

Route definition:

```dart
@TypedGoRoute<UserRoute>(path: '/users/:userId')
class UserRoute extends GoRouteData {
  const UserRoute({required this.userId});
  
  final String userId;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return UserPage(userId: userId);
  }
}
```

Navigation:

```dart
const UserRoute(userId: '123').go(context);
// Goes to /users/123
```

### Using Query Parameters

Route definition:

```dart
@TypedGoRoute<SearchRoute>(path: '/search')
class SearchRoute extends GoRouteData {
  const SearchRoute({this.query});
  
  final String? query;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return SearchPage(initialQuery: query);
  }
}
```

Navigation:

```dart
const SearchRoute(query: 'flutter').go(context);
// Goes to /search?query=flutter
```

---

## Navigation with Results

### Push and Wait for Result

```dart
final result = await context.push<bool>('/confirm');
if (result == true) {
  // User confirmed
}
```

### Return a Result

```dart
context.pop(true);  // Returns true to the previous page
```

---

## Authentication Redirects

The template automatically:
- Redirects to `/login` if not authenticated
- Redirects to `/home` if already logged in and trying to access login

This is handled in `router_notifier.dart`.

---

## Common Mistakes

### ❌ Don't Navigate Without Mount Check

```dart
// Bad - might crash if widget is disposed
await someAsyncOperation();
context.go('/home');
```

### ✅ Check if Mounted

```dart
// Good - safe navigation
await someAsyncOperation();
if (!mounted) return;
context.go('/home');
```

### ❌ Don't Use Navigator.push

```dart
// Bad - using old Navigator
Navigator.push(context, MaterialPageRoute(builder: (_) => HomePage()));
```

### ✅ Use GoRouter

```dart
// Good - using go_router
context.go('/home');
```

---

**Next:** [05_STATE_MANAGEMENT.md](./05_STATE_MANAGEMENT.md) →
