import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:permission_handler/permission_handler.dart';

part 'permission_provider.g.dart';

/// Permission provider
/// 
/// Provides permission status and request methods.
/// 
/// ## Usage
/// ```dart
/// // Check camera permission
/// final cameraStatus = await ref.read(cameraPermissionProvider.future);
/// 
/// // Request camera permission
/// final granted = await ref.read(permissionNotifierProvider.notifier)
///     .requestCamera();
/// 
/// if (granted) {
///   // Permission granted, proceed
/// }
/// ```
@riverpod
class PermissionNotifier extends _$PermissionNotifier {
  @override
  void build() {
    // No initial state needed
  }

  /// Request camera permission
  Future<bool> requestCamera() async {
    final status = await Permission.camera.request();
    ref.invalidate(cameraPermissionProvider);
    return status.isGranted;
  }

  /// Request photos permission
  Future<bool> requestPhotos() async {
    final status = await Permission.photos.request();
    ref.invalidate(photosPermissionProvider);
    return status.isGranted;
  }

  /// Request location permission
  Future<bool> requestLocation() async {
    final status = await Permission.location.request();
    ref.invalidate(locationPermissionProvider);
    return status.isGranted;
  }

  /// Request microphone permission
  Future<bool> requestMicrophone() async {
    final status = await Permission.microphone.request();
    ref.invalidate(microphonePermissionProvider);
    return status.isGranted;
  }

  /// Request notification permission
  Future<bool> requestNotification() async {
    final status = await Permission.notification.request();
    ref.invalidate(notificationPermissionProvider);
    return status.isGranted;
  }

  /// Request multiple permissions
  Future<Map<Permission, PermissionStatus>> requestMultiple(
    List<Permission> permissions,
  ) async {
    return await permissions.request();
  }
}

/// Camera permission status
@riverpod
Future<PermissionStatus> cameraPermission(Ref ref) async {
  return await Permission.camera.status;
}

/// Photos permission status
@riverpod
Future<PermissionStatus> photosPermission(Ref ref) async {
  return await Permission.photos.status;
}

/// Location permission status
@riverpod
Future<PermissionStatus> locationPermission(Ref ref) async {
  return await Permission.location.status;
}

/// Microphone permission status
@riverpod
Future<PermissionStatus> microphonePermission(Ref ref) async {
  return await Permission.microphone.status;
}

/// Notification permission status
@riverpod
Future<PermissionStatus> notificationPermission(Ref ref) async {
  return await Permission.notification.status;
}
