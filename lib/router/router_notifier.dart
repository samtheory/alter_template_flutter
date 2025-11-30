import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../core/database/database_service.dart';
import 'routes.dart';

part 'router_notifier.g.dart';

/// Router notifier for handling authentication state changes
/// 
/// Refreshes the router when auth state changes and handles redirects.
@Riverpod(keepAlive: true)
class AuthNotifier extends _$AuthNotifier implements Listenable {
  VoidCallback? _routerListener;
  bool _isAuth = false;

  @override
  bool build() {
    // Listen to auth state changes
    // ref.listen(authStateProvider, (previous, next) {
    //   _isAuth = next.isAuthenticated;
    //   _routerListener?.call();
    // });

    // For now, check token existence
    _checkAuth();
    return _isAuth;
  }

  Future<void> _checkAuth() async {
    _isAuth = await TokenStorage.hasTokens;
    _routerListener?.call();
  }

  /// Redirect logic for protected routes
  String? redirect(BuildContext context, GoRouterState state) {
    // Routes that don't require authentication
    const publicRoutes = [
      AppRoutes.splash,
      AppRoutes.login,
      AppRoutes.register,
      AppRoutes.forgotPassword,
    ];

    // Check if current route is public
    final isPublicRoute = publicRoutes.contains(state.matchedLocation);

    // If not authenticated and trying to access protected route
    if (!_isAuth && !isPublicRoute) {
      // Redirect to login with return path
      return '${AppRoutes.login}?from=${state.matchedLocation}';
    }

    // If authenticated and on auth pages, redirect to home
    if (_isAuth && isPublicRoute && state.matchedLocation != AppRoutes.splash) {
      return AppRoutes.home;
    }

    return null;
  }

  @override
  void addListener(VoidCallback listener) {
    _routerListener = listener;
  }

  @override
  void removeListener(VoidCallback listener) {
    _routerListener = null;
  }

  /// Notify router of auth state change
  void notifyListeners() {
    _routerListener?.call();
  }
}
