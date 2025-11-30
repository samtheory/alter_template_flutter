# Services

Core application services that provide essential functionality across the app.

## 📁 Files

```
services/
├── connectivity_service.dart   # Network connectivity monitoring
├── overlay_service.dart        # Global toast, modal, bottomsheet
├── permission_service.dart     # Permission requests and status
└── storage_service.dart        # Secure token and data storage
```

---

## 🔌 ConnectivityService

Monitors network connectivity status.

### Usage

```dart
import 'package:alter_template_flutter/core/core.dart';

// Check connectivity
final isConnected = await ConnectivityService.hasInternetConnection();

// Listen to changes
ConnectivityService.onConnectivityChanged.listen((result) {
  if (result == ConnectivityResult.none) {
    showNoInternetBanner();
  }
});
```

### Features

- Real-time connectivity monitoring
- Distinguishes between WiFi, mobile, and no connection
- Internet reachability check (not just network presence)

---

## 🔔 OverlayService

Display toasts, modals, and bottom sheets from anywhere in the app, including from providers!

### Setup

The navigator key is already configured in `App`:

```dart
MaterialApp.router(
  builder: (context, child) => ToastificationWrapper(child: child!),
)
```

### Usage

#### Toast Notifications

```dart
import 'package:alter_template_flutter/core/core.dart';

// Success toast
OverlayService.showSuccess('Operation completed!');

// Error toast
OverlayService.showError('Something went wrong');

// Warning toast
OverlayService.showWarning('Please check your input');

// Info toast
OverlayService.showInfo('New update available');

// Custom toast
OverlayService.showToast(
  'Custom message',
  type: ToastificationType.success,
  duration: Duration(seconds: 5),
);
```

#### Modal Dialogs

```dart
// Show modal from anywhere
OverlayService.showModal(
  child: AlertDialog(
    title: Text('Confirm'),
    content: Text('Are you sure?'),
    actions: [
      TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
      FilledButton(onPressed: () => doAction(), child: Text('Confirm')),
    ],
  ),
);

// With barrier dismissible option
OverlayService.showModal(
  child: MyCustomDialog(),
  barrierDismissible: false,
);
```

#### Bottom Sheets

```dart
// Show bottom sheet
OverlayService.showBottomSheet(
  child: Container(
    padding: EdgeInsets.all(16),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListTile(title: Text('Option 1'), onTap: () {}),
        ListTile(title: Text('Option 2'), onTap: () {}),
      ],
    ),
  ),
);

// Modal bottom sheet
OverlayService.showBottomSheet(
  child: MyBottomSheetContent(),
  isScrollControlled: true,
);
```

### Using in Providers

This is the key feature - show overlays from Riverpod providers:

```dart
@riverpod
class AuthNotifier extends _$AuthNotifier {
  Future<void> login(String email, String password) async {
    state = const AsyncLoading();
    
    final result = await _authRepository.login(email, password);
    
    result.fold(
      (failure) {
        // Show error toast from provider!
        OverlayService.showError(failure.message);
        state = AsyncError(failure, StackTrace.current);
      },
      (user) {
        OverlayService.showSuccess('Welcome back, ${user.name}!');
        state = AsyncData(user);
      },
    );
  }
}
```

---

## 🔐 PermissionService

Handle runtime permissions consistently.

### Usage

```dart
import 'package:alter_template_flutter/core/core.dart';

// Request single permission
final granted = await PermissionService.requestCamera();
if (granted) {
  openCamera();
}

// Check permission status
final status = await PermissionService.checkCamera();
if (status.isDenied) {
  showPermissionRationale();
}

// Request multiple permissions
final results = await PermissionService.requestMultiple([
  Permission.camera,
  Permission.microphone,
]);

// Open app settings
await PermissionService.openSettings();
```

### Available Permissions

| Method | Permission |
|--------|------------|
| `requestCamera()` | Camera access |
| `requestPhotos()` | Photo library |
| `requestLocation()` | Location |
| `requestMicrophone()` | Microphone |
| `requestNotification()` | Push notifications |
| `requestStorage()` | File storage |

### With Riverpod Providers

```dart
// Check permission status reactively
final cameraStatus = ref.watch(cameraPermissionProvider);

cameraStatus.when(
  data: (status) => status.isGranted 
    ? CameraView() 
    : PermissionDeniedView(),
  loading: () => CircularProgressIndicator(),
  error: (e, st) => ErrorView(),
);

// Request permission
await ref.read(permissionNotifierProvider.notifier).requestCamera();
```

---

## 💾 StorageService

Secure storage for tokens and sensitive data using `flutter_secure_storage`.

### Usage

```dart
import 'package:alter_template_flutter/core/core.dart';

// Token management
await StorageService.saveTokens(
  accessToken: 'eyJhbGc...',
  refreshToken: 'dGhpcyBp...',
);

final accessToken = await StorageService.getAccessToken();
final refreshToken = await StorageService.getRefreshToken();

await StorageService.clearTokens();

// Generic secure storage
await StorageService.write(key: 'api_key', value: 'secret');
final value = await StorageService.read(key: 'api_key');
await StorageService.delete(key: 'api_key');

// Clear all data
await StorageService.clearAll();
```

### Security Features

- **Encrypted storage** on iOS Keychain and Android Keystore
- **Automatic key derivation** for Android
- **Biometric protection** available (optional)

### Best Practices

1. **Never log tokens** - Use masked logging if needed
2. **Clear on logout** - Always call `clearTokens()` on logout
3. **Handle null** - Token may not exist, handle gracefully
4. **Use constants** - Use `StorageKeys` for key names

---

## 🏗️ Architecture Notes

All services follow these principles:

1. **Static methods** - Easy to call from anywhere
2. **No state** - Pure utility functions
3. **Error handling** - Graceful failure with logging
4. **Testable** - Can be mocked for testing

## 📝 Example: Complete Auth Flow

```dart
class AuthService {
  Future<void> login(String email, String password) async {
    // Check connectivity first
    if (!await ConnectivityService.hasInternetConnection()) {
      OverlayService.showError('No internet connection');
      return;
    }

    try {
      final response = await ApiClient.instance.post('/auth/login', data: {
        'email': email,
        'password': password,
      });

      // Save tokens securely
      await StorageService.saveTokens(
        accessToken: response.data['access_token'],
        refreshToken: response.data['refresh_token'],
      );

      OverlayService.showSuccess('Login successful!');
    } catch (e) {
      OverlayService.showError('Login failed');
    }
  }

  Future<void> logout() async {
    await StorageService.clearTokens();
    OverlayService.showInfo('You have been logged out');
  }
}
```
