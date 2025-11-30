// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'permission_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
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

@ProviderFor(PermissionNotifier)
const permissionProvider = PermissionNotifierProvider._();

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
final class PermissionNotifierProvider
    extends $NotifierProvider<PermissionNotifier, void> {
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
  const PermissionNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'permissionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$permissionNotifierHash();

  @$internal
  @override
  PermissionNotifier create() => PermissionNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$permissionNotifierHash() =>
    r'477be9233bc23495604f51c271b4e74bb95628bc';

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

abstract class _$PermissionNotifier extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  void runBuild() {
    build();
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    element.handleValue(ref, null);
  }
}

/// Camera permission status

@ProviderFor(cameraPermission)
const cameraPermissionProvider = CameraPermissionProvider._();

/// Camera permission status

final class CameraPermissionProvider
    extends
        $FunctionalProvider<
          AsyncValue<PermissionStatus>,
          PermissionStatus,
          FutureOr<PermissionStatus>
        >
    with $FutureModifier<PermissionStatus>, $FutureProvider<PermissionStatus> {
  /// Camera permission status
  const CameraPermissionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cameraPermissionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cameraPermissionHash();

  @$internal
  @override
  $FutureProviderElement<PermissionStatus> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PermissionStatus> create(Ref ref) {
    return cameraPermission(ref);
  }
}

String _$cameraPermissionHash() => r'd5bcb265918be639a8f2ba402f5e15a564161e58';

/// Photos permission status

@ProviderFor(photosPermission)
const photosPermissionProvider = PhotosPermissionProvider._();

/// Photos permission status

final class PhotosPermissionProvider
    extends
        $FunctionalProvider<
          AsyncValue<PermissionStatus>,
          PermissionStatus,
          FutureOr<PermissionStatus>
        >
    with $FutureModifier<PermissionStatus>, $FutureProvider<PermissionStatus> {
  /// Photos permission status
  const PhotosPermissionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'photosPermissionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$photosPermissionHash();

  @$internal
  @override
  $FutureProviderElement<PermissionStatus> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PermissionStatus> create(Ref ref) {
    return photosPermission(ref);
  }
}

String _$photosPermissionHash() => r'2fa21d6a64e98ed4d8a4159c981e9aa115bbc25e';

/// Location permission status

@ProviderFor(locationPermission)
const locationPermissionProvider = LocationPermissionProvider._();

/// Location permission status

final class LocationPermissionProvider
    extends
        $FunctionalProvider<
          AsyncValue<PermissionStatus>,
          PermissionStatus,
          FutureOr<PermissionStatus>
        >
    with $FutureModifier<PermissionStatus>, $FutureProvider<PermissionStatus> {
  /// Location permission status
  const LocationPermissionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'locationPermissionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$locationPermissionHash();

  @$internal
  @override
  $FutureProviderElement<PermissionStatus> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PermissionStatus> create(Ref ref) {
    return locationPermission(ref);
  }
}

String _$locationPermissionHash() =>
    r'6f0f63215662361082e78a485ad53107c9c24b47';

/// Microphone permission status

@ProviderFor(microphonePermission)
const microphonePermissionProvider = MicrophonePermissionProvider._();

/// Microphone permission status

final class MicrophonePermissionProvider
    extends
        $FunctionalProvider<
          AsyncValue<PermissionStatus>,
          PermissionStatus,
          FutureOr<PermissionStatus>
        >
    with $FutureModifier<PermissionStatus>, $FutureProvider<PermissionStatus> {
  /// Microphone permission status
  const MicrophonePermissionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'microphonePermissionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$microphonePermissionHash();

  @$internal
  @override
  $FutureProviderElement<PermissionStatus> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PermissionStatus> create(Ref ref) {
    return microphonePermission(ref);
  }
}

String _$microphonePermissionHash() =>
    r'c4a9262a3bbfe3f803c6ff3286707865f6100b8c';

/// Notification permission status

@ProviderFor(notificationPermission)
const notificationPermissionProvider = NotificationPermissionProvider._();

/// Notification permission status

final class NotificationPermissionProvider
    extends
        $FunctionalProvider<
          AsyncValue<PermissionStatus>,
          PermissionStatus,
          FutureOr<PermissionStatus>
        >
    with $FutureModifier<PermissionStatus>, $FutureProvider<PermissionStatus> {
  /// Notification permission status
  const NotificationPermissionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationPermissionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationPermissionHash();

  @$internal
  @override
  $FutureProviderElement<PermissionStatus> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PermissionStatus> create(Ref ref) {
    return notificationPermission(ref);
  }
}

String _$notificationPermissionHash() =>
    r'24257580775f3a2068564963eacf87adf33267a8';
