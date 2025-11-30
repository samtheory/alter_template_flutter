import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../services/storage_service.dart';
import '../constants/storage_keys.dart';

part 'theme_provider.g.dart';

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
@riverpod
class ThemeModeNotifier extends _$ThemeModeNotifier {
  @override
  ThemeMode build() {
    _loadThemeMode();
    return ThemeMode.system;
  }

  Future<void> _loadThemeMode() async {
    final saved = await StorageService.read(key: StorageKeys.themeMode);
    if (saved != null) {
      final mode = ThemeMode.values.firstWhere(
        (e) => e.name == saved,
        orElse: () => ThemeMode.system,
      );
      state = mode;
    }
  }

  /// Set theme mode
  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    await StorageService.write(
      key: StorageKeys.themeMode,
      value: mode.name,
    );
  }

  /// Toggle between light and dark mode
  Future<void> toggleDarkMode() async {
    if (state == ThemeMode.dark) {
      await setThemeMode(ThemeMode.light);
    } else {
      await setThemeMode(ThemeMode.dark);
    }
  }
}

/// Light theme data
final lightThemeProvider = Provider<ThemeData>((ref) {
  return FlexThemeData.light(
    scheme: FlexScheme.deepBlue,
    surfaceMode: FlexSurfaceMode.levelSurfacesLowScaffold,
    blendLevel: 9,
    subThemesData: const FlexSubThemesData(
      blendOnLevel: 10,
      blendOnColors: false,
      useMaterial3Typography: true,
      useM2StyleDividerInM3: true,
      alignedDropdown: true,
      useInputDecoratorThemeInDialogs: true,
      inputDecoratorBorderType: FlexInputBorderType.outline,
      inputDecoratorRadius: 8,
      chipRadius: 8,
      cardRadius: 12,
      dialogRadius: 16,
      bottomSheetRadius: 16,
    ),
    visualDensity: FlexColorScheme.comfortablePlatformDensity,
    useMaterial3: true,
    swapLegacyOnMaterial3: true,
    fontFamily: null, // Uses default font
  );
});

/// Dark theme data
final darkThemeProvider = Provider<ThemeData>((ref) {
  return FlexThemeData.dark(
    scheme: FlexScheme.deepBlue,
    surfaceMode: FlexSurfaceMode.levelSurfacesLowScaffold,
    blendLevel: 15,
    subThemesData: const FlexSubThemesData(
      blendOnLevel: 20,
      blendOnColors: false,
      useMaterial3Typography: true,
      useM2StyleDividerInM3: true,
      alignedDropdown: true,
      useInputDecoratorThemeInDialogs: true,
      inputDecoratorBorderType: FlexInputBorderType.outline,
      inputDecoratorRadius: 8,
      chipRadius: 8,
      cardRadius: 12,
      dialogRadius: 16,
      bottomSheetRadius: 16,
    ),
    visualDensity: FlexColorScheme.comfortablePlatformDensity,
    useMaterial3: true,
    swapLegacyOnMaterial3: true,
    fontFamily: null,
  );
});
