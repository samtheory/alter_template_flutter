# Providers

Global Riverpod providers for cross-cutting concerns like connectivity and permissions.

## 📁 Files

```
providers/
├── connectivity_provider.dart   # Network connectivity state
├── connectivity_provider.g.dart # Generated
├── permission_provider.dart     # Permission status and requests
└── permission_provider.g.dart   # Generated
```

---

## 🌐 Connectivity Provider

Monitor network connectivity status reactively.

### Usage

```dart
import 'package:alter_template_flutter/core/core.dart';

class MyWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final connectivity = ref.watch(connectivityProvider);

    return connectivity.when(
      data: (result) {
        if (result == ConnectivityResult.none) {
          return OfflineBanner();
        }
        return OnlineContent();
      },
      loading: () => CircularProgressIndicator(),
      error: (e, st) => ErrorWidget(e),
    );
  }
}
```

### Check Connection Type

```dart
final connectivity = ref.watch(connectivityProvider);

connectivity.whenData((result) {
  switch (result) {
    case ConnectivityResult.wifi:
      print('Connected via WiFi');
      break;
    case ConnectivityResult.mobile:
      print('Connected via Mobile Data');
      break;
    case ConnectivityResult.ethernet:
      print('Connected via Ethernet');
      break;
    case ConnectivityResult.none:
      print('No connection');
      break;
    default:
      print('Other connection type');
  }
});
```

### Show Offline Banner

```dart
class AppShell extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isOffline = ref.watch(connectivityProvider).whenOrNull(
      data: (result) => result == ConnectivityResult.none,
    ) ?? false;

    return Column(
      children: [
        if (isOffline)
          MaterialBanner(
            content: Text('No internet connection'),
            backgroundColor: Colors.orange,
            actions: [
              TextButton(
                onPressed: () => ref.refresh(connectivityProvider),
                child: Text('Retry'),
              ),
            ],
          ),
        Expanded(child: child),
      ],
    );
  }
}
```

---

## 🔐 Permission Provider

Handle runtime permissions with reactive state management.

### Available Providers

| Provider | Description |
|----------|-------------|
| `permissionNotifierProvider` | Request permissions |
| `cameraPermissionProvider` | Camera permission status |
| `photosPermissionProvider` | Photo library status |
| `locationPermissionProvider` | Location status |
| `microphonePermissionProvider` | Microphone status |
| `notificationPermissionProvider` | Notification status |

### Check Permission Status

```dart
class CameraButton extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cameraPermission = ref.watch(cameraPermissionProvider);

    return cameraPermission.when(
      data: (status) {
        if (status.isGranted) {
          return IconButton(
            icon: Icon(Icons.camera),
            onPressed: () => openCamera(),
          );
        } else if (status.isPermanentlyDenied) {
          return IconButton(
            icon: Icon(Icons.camera_outlined),
            onPressed: () => openAppSettings(),
          );
        } else {
          return IconButton(
            icon: Icon(Icons.camera_outlined),
            onPressed: () => _requestPermission(ref),
          );
        }
      },
      loading: () => CircularProgressIndicator(),
      error: (e, st) => Icon(Icons.error),
    );
  }

  Future<void> _requestPermission(WidgetRef ref) async {
    final granted = await ref
        .read(permissionNotifierProvider.notifier)
        .requestCamera();
    
    if (granted) {
      openCamera();
    }
  }
}
```

### Request Permissions

```dart
// Request single permission
final granted = await ref
    .read(permissionNotifierProvider.notifier)
    .requestCamera();

// Request multiple permissions
final results = await ref
    .read(permissionNotifierProvider.notifier)
    .requestMultiple([
      Permission.camera,
      Permission.microphone,
    ]);

if (results[Permission.camera]!.isGranted &&
    results[Permission.microphone]!.isGranted) {
  startVideoRecording();
}
```

### Permission Status Values

| Status | Description | Action |
|--------|-------------|--------|
| `granted` | Permission allowed | Proceed with feature |
| `denied` | User said no (can ask again) | Show rationale, request again |
| `permanentlyDenied` | User said "Don't ask again" | Direct to app settings |
| `restricted` | OS restriction (iOS) | Show explanation |
| `limited` | Partial access (iOS photos) | Work with limited access |

### Complete Permission Flow

```dart
class PhotoPickerButton extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ElevatedButton(
      onPressed: () => _handlePhotoAccess(context, ref),
      child: Text('Select Photo'),
    );
  }

  Future<void> _handlePhotoAccess(BuildContext context, WidgetRef ref) async {
    final status = await ref.read(photosPermissionProvider.future);

    if (status.isGranted || status.isLimited) {
      // Permission granted, open picker
      _openPhotoPicker();
      return;
    }

    if (status.isPermanentlyDenied) {
      // Show dialog to open settings
      final shouldOpen = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text('Permission Required'),
          content: Text(
            'Photo access is required. Please enable it in Settings.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text('Open Settings'),
            ),
          ],
        ),
      );

      if (shouldOpen == true) {
        await openAppSettings();
      }
      return;
    }

    // Request permission
    final granted = await ref
        .read(permissionNotifierProvider.notifier)
        .requestPhotos();

    if (granted) {
      _openPhotoPicker();
    }
  }

  void _openPhotoPicker() {
    // Implementation
  }
}
```

---

## 🔄 Refreshing Providers

### Manual Refresh

```dart
// Refresh connectivity status
ref.refresh(connectivityProvider);

// Refresh permission status after returning from settings
ref.refresh(cameraPermissionProvider);
```

### Auto-Refresh on App Resume

```dart
class _MyAppState extends ConsumerState<MyApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Refresh permissions when returning from settings
      ref.invalidate(cameraPermissionProvider);
      ref.invalidate(photosPermissionProvider);
    }
  }
}
```

---

## 🏗️ Creating Custom Providers

### Example: Location Provider with Caching

```dart
@riverpod
class LocationNotifier extends _$LocationNotifier {
  @override
  FutureOr<Position?> build() async {
    // Check permission first
    final status = await ref.watch(locationPermissionProvider.future);
    if (!status.isGranted) return null;
    
    // Get current location
    return await Geolocator.getCurrentPosition();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      return await Geolocator.getCurrentPosition();
    });
  }
}
```

### Example: Biometric Provider

```dart
@riverpod
Future<bool> biometricAvailable(Ref ref) async {
  final auth = LocalAuthentication();
  final canCheck = await auth.canCheckBiometrics;
  final isSupported = await auth.isDeviceSupported();
  return canCheck && isSupported;
}

@riverpod
class BiometricAuth extends _$BiometricAuth {
  @override
  bool build() => false;

  Future<bool> authenticate() async {
    final available = await ref.read(biometricAvailableProvider.future);
    if (!available) return false;

    final auth = LocalAuthentication();
    final result = await auth.authenticate(
      localizedReason: 'Authenticate to continue',
    );
    
    state = result;
    return result;
  }
}
```

---

## 📝 Best Practices

1. **Watch, don't read** - Use `ref.watch()` for reactive updates
2. **Handle all states** - Always handle loading and error states
3. **Invalidate after changes** - Refresh providers after permission changes
4. **Show rationale** - Explain why permission is needed before requesting
5. **Handle permanent denial** - Guide users to settings when needed
