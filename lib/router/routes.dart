import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Feature imports
import '../features/splash/presentation/pages/splash_page.dart';
import '../features/auth/presentation/pages/login_page.dart';
import '../features/auth/presentation/pages/register_page.dart';
import '../features/auth/presentation/pages/forgot_password_page.dart';
import '../features/home/presentation/pages/home_page.dart';
import '../features/profile/presentation/pages/profile_page.dart';
import '../features/settings/presentation/pages/settings_page.dart';
import '../features/dev/presentation/pages/dev_page.dart';

part 'routes.g.dart';

/// Route paths
/// 
/// Use these constants for navigation:
/// ```dart
/// context.go(AppRoutes.home);
/// context.push(AppRoutes.profile);
/// ```
abstract class AppRoutes {
  // Auth
  static const splash = '/';
  static const login = '/login';
  static const register = '/register';
  static const forgotPassword = '/forgot-password';

  // Main
  static const home = '/home';
  static const profile = '/profile';
  static const settings = '/settings';

  // Dev
  static const dev = '/dev';
  static const devTheme = '/dev/theme';
  static const devComponents = '/dev/components';
  static const devNetwork = '/dev/network';
  static const devStorage = '/dev/storage';
}

/// App routes using go_router_builder
/// 
/// Add @TypedGoRoute annotations to generate type-safe routes.
/// Run `dart run build_runner build` to generate routes.g.dart

@TypedGoRoute<SplashRoute>(path: '/')
class SplashRoute extends GoRouteData with $SplashRoute {
  const SplashRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SplashPage();
  }
}

@TypedGoRoute<LoginRoute>(path: '/login')
class LoginRoute extends GoRouteData with $LoginRoute {
  const LoginRoute({this.from});

  final String? from;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return LoginPage(returnPath: from);
  }
}

@TypedGoRoute<RegisterRoute>(path: '/register')
class RegisterRoute extends GoRouteData with $RegisterRoute {
  const RegisterRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const RegisterPage();
  }
}

@TypedGoRoute<ForgotPasswordRoute>(path: '/forgot-password')
class ForgotPasswordRoute extends GoRouteData with $ForgotPasswordRoute {
  const ForgotPasswordRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const ForgotPasswordPage();
  }
}

@TypedGoRoute<HomeRoute>(
  path: '/home',
  routes: [
    TypedGoRoute<ProfileRoute>(path: 'profile'),
    TypedGoRoute<SettingsRoute>(path: 'settings'),
  ],
)
class HomeRoute extends GoRouteData with $HomeRoute {
  const HomeRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const HomePage();
  }
}

class ProfileRoute extends GoRouteData with $ProfileRoute {
  const ProfileRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const ProfilePage();
  }
}

class SettingsRoute extends GoRouteData with $SettingsRoute {
  const SettingsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SettingsPage();
  }
}

@TypedGoRoute<DevRoute>(
  path: '/dev',
  routes: [
    TypedGoRoute<DevThemeRoute>(path: 'theme'),
    TypedGoRoute<DevComponentsRoute>(path: 'components'),
    TypedGoRoute<DevNetworkRoute>(path: 'network'),
    TypedGoRoute<DevStorageRoute>(path: 'storage'),
  ],
)
class DevRoute extends GoRouteData with $DevRoute {
  const DevRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const DevPage();
  }
}

class DevThemeRoute extends GoRouteData with $DevThemeRoute {
  const DevThemeRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const Scaffold(
      body: Center(child: Text('Theme Showcase')),
    );
  }
}

class DevComponentsRoute extends GoRouteData with $DevComponentsRoute {
  const DevComponentsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const Scaffold(
      body: Center(child: Text('Components Showcase')),
    );
  }
}

class DevNetworkRoute extends GoRouteData with $DevNetworkRoute {
  const DevNetworkRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const Scaffold(
      body: Center(child: Text('Network Test')),
    );
  }
}

class DevStorageRoute extends GoRouteData with $DevStorageRoute {
  const DevStorageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const Scaffold(
      body: Center(child: Text('Storage Test')),
    );
  }
}

/// Shell route for bottom navigation
/// 
/// Use this for persistent navigation:
/// ```dart
/// @TypedShellRoute<MainShellRoute>(
///   routes: [
///     TypedGoRoute<HomeRoute>(path: '/home'),
///     TypedGoRoute<SearchRoute>(path: '/search'),
///     TypedGoRoute<ProfileRoute>(path: '/profile'),
///   ],
/// )
/// class MainShellRoute extends ShellRouteData {
///   const MainShellRoute();
/// 
///   @override
///   Widget builder(BuildContext context, GoRouterState state, Widget navigator) {
///     return MainShell(child: navigator);
///   }
/// }
/// ```
