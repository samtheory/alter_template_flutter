// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'router_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Router notifier for handling authentication state changes
///
/// Refreshes the router when auth state changes and handles redirects.

@ProviderFor(AuthNotifier)
const authProvider = AuthNotifierProvider._();

/// Router notifier for handling authentication state changes
///
/// Refreshes the router when auth state changes and handles redirects.
final class AuthNotifierProvider extends $NotifierProvider<AuthNotifier, bool> {
  /// Router notifier for handling authentication state changes
  ///
  /// Refreshes the router when auth state changes and handles redirects.
  const AuthNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authNotifierHash();

  @$internal
  @override
  AuthNotifier create() => AuthNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$authNotifierHash() => r'b873699acd043800d99e1723fdb341e0dce344b7';

/// Router notifier for handling authentication state changes
///
/// Refreshes the router when auth state changes and handles redirects.

abstract class _$AuthNotifier extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
