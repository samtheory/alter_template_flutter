import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_logger.dart';

/// Riverpod provider observer for logging
/// 
/// Logs all provider lifecycle events including:
/// - Provider initialization
/// - State updates
/// - Disposal
/// - Errors
/// 
/// ## Usage
/// ```dart
/// runApp(
///   ProviderScope(
///     observers: [RiverpodLogger()],
///     child: MyApp(),
///   ),
/// );
/// ```
final class RiverpodLogger extends ProviderObserver {
  @override
  void didAddProvider(
    ProviderObserverContext context,
    Object? value,
  ) {
    AppLogger.debug('[Riverpod] Provider added: ${context.provider.name ?? context.provider.runtimeType}');
  }

  @override
  void didUpdateProvider(
    ProviderObserverContext context,
    Object? previousValue,
    Object? newValue,
  ) {
    AppLogger.debug(
      '[Riverpod] Provider updated: ${context.provider.name ?? context.provider.runtimeType}\n'
      'Previous: $previousValue\n'
      'New: $newValue',
    );
  }

  @override
  void didDisposeProvider(
    ProviderObserverContext context,
  ) {
    AppLogger.debug('[Riverpod] Provider disposed: ${context.provider.name ?? context.provider.runtimeType}');
  }

  @override
  void providerDidFail(
    ProviderObserverContext context,
    Object error,
    StackTrace stackTrace,
  ) {
    AppLogger.error(
      '[Riverpod] Provider error: ${context.provider.name ?? context.provider.runtimeType}',
      error: error,
      stackTrace: stackTrace,
    );
  }
}
