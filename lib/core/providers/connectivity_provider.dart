import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'connectivity_provider.g.dart';

/// Connectivity provider
/// 
/// Provides connectivity status across the app.
/// 
/// ## Usage
/// ```dart
/// // Watch connectivity status
/// final isConnected = ref.watch(connectivityProvider).valueOrNull ?? true;
/// 
/// // React to connectivity changes
/// ref.listen(connectivityProvider, (previous, next) {
///   next.whenData((isConnected) {
///     if (!isConnected) {
///       OverlayService.showError('No internet connection');
///     }
///   });
/// });
/// ```
@riverpod
class ConnectivityNotifier extends _$ConnectivityNotifier {
  @override
  Stream<bool> build() async* {
    final connectivity = Connectivity();
    final checker = InternetConnection();
    
    // Yield initial status
    final initial = await checker.hasInternetAccess;
    yield initial;

    // Listen for connectivity changes
    await for (final result in connectivity.onConnectivityChanged) {
      final hasConnection = result.isNotEmpty && 
          !result.contains(ConnectivityResult.none);
      
      if (hasConnection) {
        // Verify actual internet access
        final hasInternet = await checker.hasInternetAccess;
        yield hasInternet;
      } else {
        yield false;
      }
    }
  }
}

/// Simple connectivity check provider
final hasInternetProvider = FutureProvider<bool>((ref) async {
  final checker = InternetConnection();
  return await checker.hasInternetAccess;
});
