import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'routes.dart';
import 'router_notifier.dart';

/// Go Router configuration
/// 
/// ## Usage
/// ```dart
/// // In your app
/// MaterialApp.router(
///   routerConfig: ref.watch(routerProvider),
/// )
/// 
/// // Navigate
/// context.go(AppRoutes.home);
/// context.push(AppRoutes.profile);
/// 
/// // Navigate with params
/// context.goNamed(
///   'product',
///   pathParameters: {'id': '123'},
///   queryParameters: {'tab': 'reviews'},
/// );
/// 
/// // Go back
/// context.pop();
/// ```

/// Router provider
final routerProvider = Provider<GoRouter>((ref) {
  final notifier = ref.watch(authProvider.notifier);

  return GoRouter(
    navigatorKey: navigatorKey,
    refreshListenable: notifier,
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: true,
    routes: $appRoutes,
    redirect: notifier.redirect,
    errorBuilder: (context, state) => ErrorScreen(error: state.error),
  );
});

/// Global navigator key
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

/// Error screen for unknown routes
class ErrorScreen extends StatelessWidget {
  final Exception? error;

  const ErrorScreen({super.key, this.error});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Error')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Page not found',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            if (error != null)
              Text(
                error.toString(),
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => context.go(AppRoutes.home),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    );
  }
}
