import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

/// Overlay service for showing toasts, snackbars, and dialogs from anywhere
/// 
/// This service allows showing UI overlays from providers without BuildContext.
/// 
/// ## Setup
/// Add navigatorKey to MaterialApp:
/// ```dart
/// MaterialApp(
///   navigatorKey: OverlayService.navigatorKey,
///   ...
/// )
/// ```
/// 
/// ## Usage
/// ```dart
/// // Show success toast
/// OverlayService.showSuccess('Operation completed!');
/// 
/// // Show error toast
/// OverlayService.showError('Something went wrong');
/// 
/// // Show warning toast
/// OverlayService.showWarning('Please check your input');
/// 
/// // Show info toast
/// OverlayService.showInfo('New update available');
/// 
/// // Show custom dialog
/// final result = await OverlayService.showConfirmDialog(
///   title: 'Confirm',
///   message: 'Are you sure?',
/// );
/// 
/// // Show bottom sheet
/// await OverlayService.showBottomSheet(
///   child: MyBottomSheetContent(),
/// );
/// ```
class OverlayService {
  OverlayService._();

  /// Navigator key for accessing context without BuildContext
  static final GlobalKey<NavigatorState> navigatorKey = 
      GlobalKey<NavigatorState>();

  /// Get current context
  static BuildContext? get context => navigatorKey.currentContext;

  /// Get overlay context
  static OverlayState? get overlay => navigatorKey.currentState?.overlay;

  // ==================== Toasts ====================

  /// Show success toast
  static ToastificationItem showSuccess(
    String message, {
    String? title,
    Duration duration = const Duration(seconds: 3),
    Alignment alignment = Alignment.topRight,
  }) {
    return toastification.show(
      context: context,
      type: ToastificationType.success,
      style: ToastificationStyle.flatColored,
      title: title != null ? Text(title) : null,
      description: Text(message),
      alignment: alignment,
      autoCloseDuration: duration,
      showProgressBar: true,
      dragToClose: true,
    );
  }

  /// Show error toast
  static ToastificationItem showError(
    String message, {
    String? title,
    Duration duration = const Duration(seconds: 5),
    Alignment alignment = Alignment.topRight,
  }) {
    return toastification.show(
      context: context,
      type: ToastificationType.error,
      style: ToastificationStyle.flatColored,
      title: title != null ? Text(title) : null,
      description: Text(message),
      alignment: alignment,
      autoCloseDuration: duration,
      showProgressBar: true,
      dragToClose: true,
    );
  }

  /// Show warning toast
  static ToastificationItem showWarning(
    String message, {
    String? title,
    Duration duration = const Duration(seconds: 4),
    Alignment alignment = Alignment.topRight,
  }) {
    return toastification.show(
      context: context,
      type: ToastificationType.warning,
      style: ToastificationStyle.flatColored,
      title: title != null ? Text(title) : null,
      description: Text(message),
      alignment: alignment,
      autoCloseDuration: duration,
      showProgressBar: true,
      dragToClose: true,
    );
  }

  /// Show info toast
  static ToastificationItem showInfo(
    String message, {
    String? title,
    Duration duration = const Duration(seconds: 3),
    Alignment alignment = Alignment.topRight,
  }) {
    return toastification.show(
      context: context,
      type: ToastificationType.info,
      style: ToastificationStyle.flatColored,
      title: title != null ? Text(title) : null,
      description: Text(message),
      alignment: alignment,
      autoCloseDuration: duration,
      showProgressBar: true,
      dragToClose: true,
    );
  }

  /// Show custom toast
  static ToastificationItem showCustom({
    required Widget child,
    Duration duration = const Duration(seconds: 3),
    Alignment alignment = Alignment.topRight,
  }) {
    return toastification.showCustom(
      context: context,
      builder: (context, item) => child,
      alignment: alignment,
      autoCloseDuration: duration,
    );
  }

  /// Dismiss all toasts
  static void dismissAllToasts() {
    toastification.dismissAll();
  }

  // ==================== Snackbars ====================

  /// Show snackbar
  static void showSnackBar(
    String message, {
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
    Color? backgroundColor,
  }) {
    if (context == null) return;
    
    ScaffoldMessenger.of(context!).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration,
        action: action,
        backgroundColor: backgroundColor,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// Hide current snackbar
  static void hideSnackBar() {
    if (context == null) return;
    ScaffoldMessenger.of(context!).hideCurrentSnackBar();
  }

  // ==================== Dialogs ====================

  /// Show confirm dialog
  static Future<bool?> showConfirmDialog({
    required String title,
    required String message,
    String confirmText = 'Confirm',
    String cancelText = 'Cancel',
    Color? confirmColor,
    bool barrierDismissible = true,
  }) async {
    if (context == null) return null;

    return showDialog<bool>(
      context: context!,
      barrierDismissible: barrierDismissible,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(cancelText),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: confirmColor != null
                ? FilledButton.styleFrom(backgroundColor: confirmColor)
                : null,
            child: Text(confirmText),
          ),
        ],
      ),
    );
  }

  /// Show alert dialog
  static Future<void> showAlert({
    required String title,
    required String message,
    String buttonText = 'OK',
  }) async {
    if (context == null) return;

    return showDialog<void>(
      context: context!,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(buttonText),
          ),
        ],
      ),
    );
  }

  /// Show custom dialog
  static Future<T?> showCustomDialog<T>({
    required Widget Function(BuildContext) builder,
    bool barrierDismissible = true,
    Color? barrierColor,
  }) async {
    if (context == null) return null;

    return showDialog<T>(
      context: context!,
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor,
      builder: builder,
    );
  }

  // ==================== Bottom Sheets ====================

  /// Show bottom sheet
  static Future<T?> showBottomSheet<T>({
    required Widget child,
    bool isDismissible = true,
    bool enableDrag = true,
    bool isScrollControlled = true,
    bool useSafeArea = true,
    Color? backgroundColor,
  }) async {
    if (context == null) return null;

    return showModalBottomSheet<T>(
      context: context!,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      isScrollControlled: isScrollControlled,
      useSafeArea: useSafeArea,
      backgroundColor: backgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => child,
    );
  }

  /// Show bottom sheet with builder
  static Future<T?> showBottomSheetBuilder<T>({
    required Widget Function(BuildContext) builder,
    bool isDismissible = true,
    bool enableDrag = true,
    bool isScrollControlled = true,
    bool useSafeArea = true,
    Color? backgroundColor,
  }) async {
    if (context == null) return null;

    return showModalBottomSheet<T>(
      context: context!,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      isScrollControlled: isScrollControlled,
      useSafeArea: useSafeArea,
      backgroundColor: backgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: builder,
    );
  }

  // ==================== Loading ====================

  /// Show loading overlay
  static void showLoading({String? message}) {
    if (context == null) return;

    showDialog(
      context: context!,
      barrierDismissible: false,
      builder: (ctx) => PopScope(
        canPop: false,
        child: Center(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(),
                  if (message != null) ...[
                    const SizedBox(height: 16),
                    Text(message),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Hide loading overlay
  static void hideLoading() {
    if (context == null) return;
    Navigator.of(context!).pop();
  }
}
