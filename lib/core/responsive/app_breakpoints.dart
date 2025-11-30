import 'package:responsive_framework/responsive_framework.dart';

/// App breakpoints for responsive design
/// 
/// Defines the breakpoints used throughout the app.
/// 
/// ## Breakpoints
/// - Mobile: 0 - 450
/// - Tablet: 451 - 800
/// - Desktop: 801 - 1920
/// - 4K: 1921+
/// 
/// ## Usage
/// ```dart
/// ResponsiveBreakpoints.builder(
///   breakpoints: AppBreakpoints.breakpoints,
///   child: child,
/// )
/// 
/// // Check current breakpoint
/// if (ResponsiveBreakpoints.of(context).isMobile) {
///   // Mobile layout
/// }
/// ```
class AppBreakpoints {
  AppBreakpoints._();

  /// Mobile max width
  static const double mobileMaxWidth = 450;

  /// Tablet max width
  static const double tabletMaxWidth = 800;

  /// Desktop max width
  static const double desktopMaxWidth = 1920;

  /// Default breakpoints for ResponsiveBreakpoints.builder
  static List<Breakpoint> get breakpoints => [
        const Breakpoint(start: 0, end: mobileMaxWidth, name: MOBILE),
        const Breakpoint(start: mobileMaxWidth + 1, end: tabletMaxWidth, name: TABLET),
        const Breakpoint(start: tabletMaxWidth + 1, end: desktopMaxWidth, name: DESKTOP),
        const Breakpoint(start: desktopMaxWidth + 1, end: double.infinity, name: '4K'),
      ];

  /// Breakpoint names
  static const String mobile = MOBILE;
  static const String tablet = TABLET;
  static const String desktop = DESKTOP;
  static const String fourK = '4K';
}
