// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'theme_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Theme mode provider
///
/// Manages app theme (light, dark, system).
///
/// ## Usage
/// ```dart
/// // Get current theme mode
/// final themeMode = ref.watch(themeModeProvider);
///
/// // Change theme mode
/// ref.read(themeModeProvider.notifier).setThemeMode(ThemeMode.dark);
///
/// // Toggle dark mode
/// ref.read(themeModeProvider.notifier).toggleDarkMode();
/// ```

@ProviderFor(ThemeModeNotifier)
const themeModeProvider = ThemeModeNotifierProvider._();

/// Theme mode provider
///
/// Manages app theme (light, dark, system).
///
/// ## Usage
/// ```dart
/// // Get current theme mode
/// final themeMode = ref.watch(themeModeProvider);
///
/// // Change theme mode
/// ref.read(themeModeProvider.notifier).setThemeMode(ThemeMode.dark);
///
/// // Toggle dark mode
/// ref.read(themeModeProvider.notifier).toggleDarkMode();
/// ```
final class ThemeModeNotifierProvider
    extends $NotifierProvider<ThemeModeNotifier, ThemeMode> {
  /// Theme mode provider
  ///
  /// Manages app theme (light, dark, system).
  ///
  /// ## Usage
  /// ```dart
  /// // Get current theme mode
  /// final themeMode = ref.watch(themeModeProvider);
  ///
  /// // Change theme mode
  /// ref.read(themeModeProvider.notifier).setThemeMode(ThemeMode.dark);
  ///
  /// // Toggle dark mode
  /// ref.read(themeModeProvider.notifier).toggleDarkMode();
  /// ```
  const ThemeModeNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'themeModeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$themeModeNotifierHash();

  @$internal
  @override
  ThemeModeNotifier create() => ThemeModeNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ThemeMode value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ThemeMode>(value),
    );
  }
}

String _$themeModeNotifierHash() => r'9d33d897f42bca740da7dc51812e87bf3830f1c9';

/// Theme mode provider
///
/// Manages app theme (light, dark, system).
///
/// ## Usage
/// ```dart
/// // Get current theme mode
/// final themeMode = ref.watch(themeModeProvider);
///
/// // Change theme mode
/// ref.read(themeModeProvider.notifier).setThemeMode(ThemeMode.dark);
///
/// // Toggle dark mode
/// ref.read(themeModeProvider.notifier).toggleDarkMode();
/// ```

abstract class _$ThemeModeNotifier extends $Notifier<ThemeMode> {
  ThemeMode build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<ThemeMode, ThemeMode>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ThemeMode, ThemeMode>,
              ThemeMode,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
