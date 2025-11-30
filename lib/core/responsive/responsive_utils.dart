import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';

/// Responsive utility functions and widgets
/// 
/// ## Usage
/// ```dart
/// // Get responsive value
/// final padding = ResponsiveUtils.value<double>(
///   context,
///   mobile: 16,
///   tablet: 24,
///   desktop: 32,
/// );
/// 
/// // Responsive widget
/// ResponsiveUtils.builder(
///   context,
///   mobile: MobileLayout(),
///   tablet: TabletLayout(),
///   desktop: DesktopLayout(),
/// )
/// ```
class ResponsiveUtils {
  ResponsiveUtils._();

  /// Get responsive value based on breakpoint
  static T value<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    T? desktop,
    T? fourK,
  }) {
    final breakpoints = ResponsiveBreakpoints.of(context);

    if (breakpoints.largerThan(DESKTOP)) {
      return fourK ?? desktop ?? tablet ?? mobile;
    }
    if (breakpoints.largerThan(TABLET)) {
      return desktop ?? tablet ?? mobile;
    }
    if (breakpoints.largerThan(MOBILE)) {
      return tablet ?? mobile;
    }
    return mobile;
  }

  /// Build responsive widget based on breakpoint
  static Widget builder(
    BuildContext context, {
    required Widget mobile,
    Widget? tablet,
    Widget? desktop,
    Widget? fourK,
  }) {
    return value<Widget>(
      context,
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
      fourK: fourK,
    );
  }

  /// Get responsive padding
  static EdgeInsets padding(
    BuildContext context, {
    double mobile = 16,
    double? tablet,
    double? desktop,
  }) {
    final value = ResponsiveUtils.value<double>(
      context,
      mobile: mobile,
      tablet: tablet ?? mobile * 1.5,
      desktop: desktop ?? mobile * 2,
    );
    return EdgeInsets.all(value);
  }

  /// Get responsive horizontal padding
  static EdgeInsets horizontalPadding(
    BuildContext context, {
    double mobile = 16,
    double? tablet,
    double? desktop,
  }) {
    final value = ResponsiveUtils.value<double>(
      context,
      mobile: mobile,
      tablet: tablet ?? mobile * 1.5,
      desktop: desktop ?? mobile * 2,
    );
    return EdgeInsets.symmetric(horizontal: value);
  }

  /// Get responsive spacing
  static double spacing(
    BuildContext context, {
    double mobile = 16,
    double? tablet,
    double? desktop,
  }) {
    return ResponsiveUtils.value<double>(
      context,
      mobile: mobile,
      tablet: tablet ?? mobile * 1.25,
      desktop: desktop ?? mobile * 1.5,
    );
  }

  /// Get responsive font size
  static double fontSize(
    BuildContext context, {
    required double mobile,
    double? tablet,
    double? desktop,
  }) {
    return ResponsiveUtils.value<double>(
      context,
      mobile: mobile,
      tablet: tablet ?? mobile * 1.1,
      desktop: desktop ?? mobile * 1.2,
    );
  }

  /// Get responsive grid column count
  static int gridColumns(
    BuildContext context, {
    int mobile = 1,
    int tablet = 2,
    int desktop = 3,
    int fourK = 4,
  }) {
    return ResponsiveUtils.value<int>(
      context,
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
      fourK: fourK,
    );
  }

  /// Get max content width for centered layouts
  static double maxContentWidth(
    BuildContext context, {
    double mobile = double.infinity,
    double tablet = 720,
    double desktop = 1200,
    double fourK = 1400,
  }) {
    return ResponsiveUtils.value<double>(
      context,
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
      fourK: fourK,
    );
  }

  /// Check if current device is mobile
  static bool isMobile(BuildContext context) {
    return ResponsiveBreakpoints.of(context).isMobile;
  }

  /// Check if current device is tablet
  static bool isTablet(BuildContext context) {
    return ResponsiveBreakpoints.of(context).isTablet;
  }

  /// Check if current device is desktop
  static bool isDesktop(BuildContext context) {
    return ResponsiveBreakpoints.of(context).isDesktop;
  }

  /// Check if larger than mobile
  static bool isLargerThanMobile(BuildContext context) {
    return ResponsiveBreakpoints.of(context).largerThan(MOBILE);
  }

  /// Check if smaller than tablet
  static bool isSmallerThanTablet(BuildContext context) {
    return ResponsiveBreakpoints.of(context).smallerThan(TABLET);
  }
}

/// Responsive box constraints widget
class ResponsiveConstraints extends StatelessWidget {
  final Widget child;
  final double? maxWidth;

  const ResponsiveConstraints({
    super.key,
    required this.child,
    this.maxWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: maxWidth ?? ResponsiveUtils.maxContentWidth(context),
        ),
        child: child,
      ),
    );
  }
}

/// Responsive grid view
class ResponsiveGrid extends StatelessWidget {
  final List<Widget> children;
  final double spacing;
  final double runSpacing;
  final int? columns;

  const ResponsiveGrid({
    super.key,
    required this.children,
    this.spacing = 16,
    this.runSpacing = 16,
    this.columns,
  });

  @override
  Widget build(BuildContext context) {
    final columnCount = columns ?? ResponsiveUtils.gridColumns(context);

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columnCount,
        crossAxisSpacing: spacing,
        mainAxisSpacing: runSpacing,
      ),
      itemCount: children.length,
      itemBuilder: (context, index) => children[index],
    );
  }
}
