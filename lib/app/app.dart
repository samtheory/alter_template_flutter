import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:toastification/toastification.dart';

import '../core/core.dart';
import '../router/app_router.dart';

/// Main application widget
/// 
/// This widget sets up:
/// - Material 3 theming with FlexColorScheme
/// - Responsive breakpoints
/// - Toast notifications
/// - GoRouter navigation
class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final themeMode = ref.watch(themeModeProvider);
    final lightTheme = ref.watch(lightThemeProvider);
    final darkTheme = ref.watch(darkThemeProvider);

    return ToastificationWrapper(
      child: MaterialApp.router(
        title: AppConstants.appName,
        debugShowCheckedModeBanner: Env.isDevelopment,
        
        // Theme configuration using FlexColorScheme
        theme: lightTheme,
        darkTheme: darkTheme,
        themeMode: themeMode,

        // Router configuration
        routerConfig: router,

        // Responsive framework configuration
        builder: (context, child) {
          return ResponsiveBreakpoints.builder(
            breakpoints: AppBreakpoints.breakpoints,
            child: child!,
          );
        },
      ),
    );
  }
}
