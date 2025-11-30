import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'core/core.dart';

/// Application entry point
/// 
/// This is the main entry point for the application.
/// It initializes all required services and providers before running the app.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize core services
  await AppInitializer.init();

  // Run the app with Riverpod provider scope
  runApp(
    ProviderScope(
      observers: [
        if (Env.isDevelopment) RiverpodLogger(),
      ],
      child: const App(),
    ),
  );
}
