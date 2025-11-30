import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';

/// Responsive helper extensions for BuildContext
extension ResponsiveContextExtension on BuildContext {
  /// Get screen width
  double get screenWidth => MediaQuery.of(this).size.width;

  /// Get screen height
  double get screenHeight => MediaQuery.of(this).size.height;

  /// Check if device is mobile
  bool get isMobile => ResponsiveBreakpoints.of(this).isMobile;

  /// Check if device is tablet
  bool get isTablet => ResponsiveBreakpoints.of(this).isTablet;

  /// Check if device is desktop
  bool get isDesktop => ResponsiveBreakpoints.of(this).isDesktop;

  /// Check if device is larger than mobile
  bool get isLargerThanMobile => ResponsiveBreakpoints.of(this).largerThan(MOBILE);

  /// Check if device is smaller than tablet
  bool get isSmallerThanTablet => ResponsiveBreakpoints.of(this).smallerThan(TABLET);

  /// Get responsive value based on breakpoint
  T responsive<T>({
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    if (isDesktop && desktop != null) return desktop;
    if (isTablet && tablet != null) return tablet;
    return mobile;
  }
}

/// Theme extensions for BuildContext
extension ThemeContextExtension on BuildContext {
  /// Get current theme
  ThemeData get theme => Theme.of(this);

  /// Get current color scheme
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  /// Get current text theme
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// Check if dark mode is enabled
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  /// Get primary color
  Color get primaryColor => colorScheme.primary;

  /// Get secondary color
  Color get secondaryColor => colorScheme.secondary;

  /// Get surface color
  Color get surfaceColor => colorScheme.surface;

  /// Get background color
  Color get backgroundColor => colorScheme.surface;

  /// Get error color
  Color get errorColor => colorScheme.error;
}

/// MediaQuery extensions for BuildContext
extension MediaQueryContextExtension on BuildContext {
  /// Get media query data
  MediaQueryData get mediaQuery => MediaQuery.of(this);

  /// Get safe area padding
  EdgeInsets get padding => MediaQuery.of(this).padding;

  /// Get view insets (keyboard height)
  EdgeInsets get viewInsets => MediaQuery.of(this).viewInsets;

  /// Get orientation
  Orientation get orientation => MediaQuery.of(this).orientation;

  /// Check if keyboard is visible
  bool get isKeyboardVisible => MediaQuery.of(this).viewInsets.bottom > 0;

  /// Get device pixel ratio
  double get devicePixelRatio => MediaQuery.of(this).devicePixelRatio;
}

/// Navigation extensions for BuildContext
extension NavigationContextExtension on BuildContext {
  /// Pop current route
  void pop<T>([T? result]) => Navigator.of(this).pop(result);

  /// Push named route
  Future<T?> pushNamed<T>(String routeName, {Object? arguments}) =>
      Navigator.of(this).pushNamed(routeName, arguments: arguments);

  /// Push replacement named route
  Future<T?> pushReplacementNamed<T, TO>(
    String routeName, {
    Object? arguments,
    TO? result,
  }) =>
      Navigator.of(this).pushReplacementNamed(
        routeName,
        arguments: arguments,
        result: result,
      );

  /// Pop until route name
  void popUntil(String routeName) =>
      Navigator.of(this).popUntil(ModalRoute.withName(routeName));

  /// Check if can pop
  bool get canPop => Navigator.of(this).canPop();
}

/// Scaffold extensions for BuildContext
extension ScaffoldContextExtension on BuildContext {
  /// Show snackbar
  void showSnackBar(
    String message, {
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
  }) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration,
        action: action,
      ),
    );
  }

  /// Hide current snackbar
  void hideSnackBar() {
    ScaffoldMessenger.of(this).hideCurrentSnackBar();
  }

  /// Show material banner
  void showBanner(Widget content, {List<Widget>? actions}) {
    ScaffoldMessenger.of(this).showMaterialBanner(
      MaterialBanner(
        content: content,
        actions: actions ?? [
          TextButton(
            onPressed: () => ScaffoldMessenger.of(this).hideCurrentMaterialBanner(),
            child: const Text('DISMISS'),
          ),
        ],
      ),
    );
  }

  /// Hide current material banner
  void hideBanner() {
    ScaffoldMessenger.of(this).hideCurrentMaterialBanner();
  }
}

/// FocusScope extensions for BuildContext
extension FocusScopeContextExtension on BuildContext {
  /// Unfocus current focus node (hide keyboard)
  void unfocus() {
    FocusScope.of(this).unfocus();
  }

  /// Request focus on a node
  void requestFocus(FocusNode node) {
    FocusScope.of(this).requestFocus(node);
  }
}
