import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';

import '../logging/app_logger.dart';
import 'overlay_service.dart';

/// Permission service for handling app permissions
/// 
/// ## Usage
/// ```dart
/// // Request single permission
/// final granted = await PermissionService.requestCamera();
/// 
/// // Request multiple permissions
/// final results = await PermissionService.requestMultiple([
///   Permission.camera,
///   Permission.photos,
/// ]);
/// 
/// // Check permission status
/// final status = await PermissionService.checkCamera();
/// ```
class PermissionService {
  PermissionService._();

  // ==================== Camera ====================

  /// Request camera permission
  static Future<bool> requestCamera() async {
    return await _requestPermission(Permission.camera, 'Camera');
  }

  /// Check camera permission
  static Future<PermissionStatus> checkCamera() async {
    return await Permission.camera.status;
  }

  // ==================== Photos/Gallery ====================

  /// Request photos permission
  static Future<bool> requestPhotos() async {
    if (Platform.isAndroid) {
      // For Android 13+
      final androidInfo = await _getAndroidVersion();
      if (androidInfo >= 33) {
        return await _requestPermission(Permission.photos, 'Photos');
      }
      return await _requestPermission(Permission.storage, 'Storage');
    }
    return await _requestPermission(Permission.photos, 'Photos');
  }

  /// Check photos permission
  static Future<PermissionStatus> checkPhotos() async {
    if (Platform.isAndroid) {
      final androidInfo = await _getAndroidVersion();
      if (androidInfo >= 33) {
        return await Permission.photos.status;
      }
      return await Permission.storage.status;
    }
    return await Permission.photos.status;
  }

  // ==================== Location ====================

  /// Request location permission
  static Future<bool> requestLocation() async {
    return await _requestPermission(Permission.location, 'Location');
  }

  /// Request location always permission
  static Future<bool> requestLocationAlways() async {
    // First request when in use
    final whenInUse = await _requestPermission(
      Permission.locationWhenInUse,
      'Location',
    );
    if (!whenInUse) return false;

    // Then request always
    return await _requestPermission(
      Permission.locationAlways,
      'Background Location',
    );
  }

  /// Check location permission
  static Future<PermissionStatus> checkLocation() async {
    return await Permission.location.status;
  }

  // ==================== Microphone ====================

  /// Request microphone permission
  static Future<bool> requestMicrophone() async {
    return await _requestPermission(Permission.microphone, 'Microphone');
  }

  /// Check microphone permission
  static Future<PermissionStatus> checkMicrophone() async {
    return await Permission.microphone.status;
  }

  // ==================== Notifications ====================

  /// Request notification permission
  static Future<bool> requestNotification() async {
    return await _requestPermission(Permission.notification, 'Notification');
  }

  /// Check notification permission
  static Future<PermissionStatus> checkNotification() async {
    return await Permission.notification.status;
  }

  // ==================== Contacts ====================

  /// Request contacts permission
  static Future<bool> requestContacts() async {
    return await _requestPermission(Permission.contacts, 'Contacts');
  }

  /// Check contacts permission
  static Future<PermissionStatus> checkContacts() async {
    return await Permission.contacts.status;
  }

  // ==================== Storage ====================

  /// Request storage permission (for older Android versions)
  static Future<bool> requestStorage() async {
    if (Platform.isAndroid) {
      final androidInfo = await _getAndroidVersion();
      if (androidInfo >= 33) {
        // Android 13+ doesn't need storage permission
        return true;
      }
      return await _requestPermission(Permission.storage, 'Storage');
    }
    return true;
  }

  /// Check storage permission
  static Future<PermissionStatus> checkStorage() async {
    return await Permission.storage.status;
  }

  // ==================== Multiple Permissions ====================

  /// Request multiple permissions
  static Future<Map<Permission, PermissionStatus>> requestMultiple(
    List<Permission> permissions,
  ) async {
    if (kIsWeb) {
      return {for (var p in permissions) p: PermissionStatus.granted};
    }
    return await permissions.request();
  }

  /// Check multiple permissions
  static Future<Map<Permission, PermissionStatus>> checkMultiple(
    List<Permission> permissions,
  ) async {
    final results = <Permission, PermissionStatus>{};
    for (final permission in permissions) {
      results[permission] = await permission.status;
    }
    return results;
  }

  // ==================== Helpers ====================

  /// Request a single permission with handling
  static Future<bool> _requestPermission(
    Permission permission,
    String permissionName,
  ) async {
    // Skip on web
    if (kIsWeb) return true;

    try {
      final status = await permission.status;

      if (status.isGranted) {
        return true;
      }

      if (status.isPermanentlyDenied) {
        // Show dialog to open settings
        final shouldOpenSettings = await OverlayService.showConfirmDialog(
          title: '$permissionName Required',
          message: '$permissionName permission is required but has been '
              'permanently denied. Please enable it in settings.',
          confirmText: 'Open Settings',
        );

        if (shouldOpenSettings == true) {
          await openAppSettings();
        }
        return false;
      }

      // Request the permission
      final result = await permission.request();

      if (result.isGranted) {
        AppLogger.info('$permissionName permission granted');
        return true;
      }

      if (result.isDenied) {
        AppLogger.warning('$permissionName permission denied');
        OverlayService.showWarning(
          '$permissionName permission is required for this feature',
        );
        return false;
      }

      if (result.isPermanentlyDenied) {
        AppLogger.warning('$permissionName permission permanently denied');
        final shouldOpenSettings = await OverlayService.showConfirmDialog(
          title: '$permissionName Required',
          message: '$permissionName permission is required. '
              'Please enable it in settings.',
          confirmText: 'Open Settings',
        );

        if (shouldOpenSettings == true) {
          await openAppSettings();
        }
        return false;
      }

      return false;
    } catch (e) {
      AppLogger.error('Error requesting $permissionName permission', error: e);
      return false;
    }
  }

  /// Get Android SDK version
  static Future<int> _getAndroidVersion() async {
    if (!Platform.isAndroid) return 0;
    // This would typically use device_info_plus package
    // For now, assume Android 33+
    return 33;
  }

  /// Check if all permissions in a list are granted
  static Future<bool> areAllGranted(List<Permission> permissions) async {
    for (final permission in permissions) {
      final status = await permission.status;
      if (!status.isGranted) {
        return false;
      }
    }
    return true;
  }

  /// Check if any permission in a list is denied
  static Future<bool> isAnyDenied(List<Permission> permissions) async {
    for (final permission in permissions) {
      final status = await permission.status;
      if (status.isDenied || status.isPermanentlyDenied) {
        return true;
      }
    }
    return false;
  }
}
