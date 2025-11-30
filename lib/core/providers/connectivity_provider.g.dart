// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'connectivity_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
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

@ProviderFor(ConnectivityNotifier)
const connectivityProvider = ConnectivityNotifierProvider._();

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
final class ConnectivityNotifierProvider
    extends $StreamNotifierProvider<ConnectivityNotifier, bool> {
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
  const ConnectivityNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'connectivityProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$connectivityNotifierHash();

  @$internal
  @override
  ConnectivityNotifier create() => ConnectivityNotifier();
}

String _$connectivityNotifierHash() =>
    r'7832fadd3294e3feec035d539db0f03b6fa95293';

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

abstract class _$ConnectivityNotifier extends $StreamNotifier<bool> {
  Stream<bool> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<bool>, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<bool>, bool>,
              AsyncValue<bool>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
