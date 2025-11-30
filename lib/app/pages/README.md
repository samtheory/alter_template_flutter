# 📄 App Pages

All routable pages in one place for easy navigation overview.

## 🎯 Purpose

This folder contains **all pages accessible via routes**. Each page is a thin shell that:
1. Receives route parameters
2. Composes content from features or widgets
3. Handles page-level concerns (scaffold, app bar, etc.)

## 📁 Structure

```
pages/
├── splash/                 → Route: /
│   └── splash_page.dart
├── auth/                   → Auth routes
│   ├── login_page.dart          → /login
│   ├── register_page.dart       → /register
│   └── forgot_password_page.dart → /forgot-password
├── home/                   → Route: /home
│   └── home_page.dart
├── profile/                → Route: /profile
│   └── profile_page.dart
├── settings/               → Route: /settings
│   └── settings_page.dart
└── dev/                    → Dev routes (debug only)
    ├── dev_page.dart            → /dev
    ├── dev_theme_page.dart      → /dev/theme
    ├── dev_components_page.dart → /dev/components
    ├── dev_network_page.dart    → /dev/network
    └── dev_storage_page.dart    → /dev/storage
```

## 🗺️ All Routes Reference

| Route | Page | Description |
|-------|------|-------------|
| `/` | `SplashPage` | Initial loading screen |
| `/login` | `LoginPage` | User authentication |
| `/register` | `RegisterPage` | New user registration |
| `/forgot-password` | `ForgotPasswordPage` | Password reset |
| `/home` | `HomePage` | Main dashboard |
| `/profile` | `ProfilePage` | User profile |
| `/settings` | `SettingsPage` | App preferences |
| `/dev` | `DevPage` | Developer tools |
| `/dev/theme` | `DevThemePage` | Theme showcase |
| `/dev/components` | `DevComponentsPage` | Component showcase |
| `/dev/network` | `DevNetworkPage` | Network testing |
| `/dev/storage` | `DevStoragePage` | Storage management |

## 💡 Usage Pattern

### Simple Page (no parameters)

```dart
/// Route: /home
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: const HomeContent(), // Content from feature
    );
  }
}
```

### Page with Parameters

```dart
/// Route: /user/:userId
class UserPage extends ConsumerWidget {
  const UserPage({super.key, required this.userId});

  final String userId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('User')),
      body: UserContent(userId: userId),
    );
  }
}
```

### Page Composing Multiple Features

```dart
/// Route: /dashboard
class DashboardPage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Row(
        children: [
          const NavigationRail(),      // From features/navigation
          Expanded(
            child: Column(
              children: [
                const StatsHeader(),    // From features/stats
                const FeedList(),       // From features/feed
              ],
            ),
          ),
        ],
      ),
    );
  }
}
```

## 📝 Adding a New Page

1. Create page file in appropriate folder:
   ```
   lib/app/pages/[section]/[name]_page.dart
   ```

2. Export in `pages.dart`:
   ```dart
   export '[section]/[name]_page.dart';
   ```

3. Add route in `router/routes.dart`:
   ```dart
   @TypedGoRoute<NewPageRoute>(path: '/new-page')
   class NewPageRoute extends GoRouteData with $NewPageRoute {
     const NewPageRoute();

     @override
     Widget build(BuildContext context, GoRouterState state) {
       return const NewPage();
     }
   }
   ```

4. Add route constant in `AppRoutes`:
   ```dart
   static const newPage = '/new-page';
   ```

5. Run code generation:
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

## ✅ Best Practices

- **One page per route** - Keep pages focused
- **Thin shells** - Pages should delegate to features
- **Document routes** - Add `/// Route: /path` comments
- **Use constants** - Navigate with `AppRoutes.xxx`
- **Check mounted** - After async operations before navigation
