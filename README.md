# Flutter DDD Template

A production-ready Flutter template following Domain-Driven Design (DDD) architecture with best practices, code generation, and comprehensive tooling.

## 🚀 Features

### Architecture

- **DDD (Domain-Driven Design)** - Clean separation of concerns with feature-based structure
- **Layered Architecture** - Data, Domain, and Presentation layers per feature
- **Functional Programming** - Either pattern for error handling with `fpdart`

### State Management & DI

- **Riverpod** - Modern state management with code generation
- **Injectable** - Dependency injection with GetIt

### Routing

- **Go Router** - Declarative routing with type-safe navigation
- **Go Router Builder** - Code generation for routes

### Networking

- **Dio** - HTTP client with interceptors
- **Retrofit** - Type-safe API client code generation
- **Auth Interceptor** - Automatic token management and refresh
- **Pretty Dio Logger** - Beautiful API logging

### Local Storage

- **Hive CE** - Fast NoSQL database
- **Flutter Secure Storage** - Encrypted storage for tokens

### UI/UX

- **Flex Color Scheme** - Material 3 theming with light/dark modes
- **Responsive Framework** - Responsive design utilities
- **Toastification** - Toast notifications from anywhere

### Code Generation

- **Freezed** - Immutable data classes
- **JSON Serializable** - JSON parsing
- **Flutter Gen Runner** - Asset generation

### Developer Experience

- **Logger** - Structured logging
- **Talker** - Advanced logging with UI
- **Dev Routes** - Developer tools page

## 📁 Project Structure

```
lib/
├── main.dart                 # App entry point
├── app/
│   ├── app.dart              # Main app widget
│   └── pages/                # 🆕 All routable pages in one place!
│       ├── splash/           # Route: /
│       ├── auth/             # Routes: /login, /register, /forgot-password
│       ├── home/             # Route: /home
│       ├── profile/          # Route: /profile
│       ├── settings/         # Route: /settings
│       └── dev/              # Routes: /dev, /dev/theme, etc.
├── core/
│   ├── config/               # App configuration
│   │   ├── app_config.dart   # Runtime configuration
│   │   ├── env.dart          # Environment variables
│   │   └── injectable_config.dart  # DI setup
│   ├── constants/            # App constants
│   │   ├── api_constants.dart
│   │   ├── app_constants.dart
│   │   └── storage_keys.dart
│   ├── database/             # Local database
│   │   └── database_service.dart
│   ├── error/                # Error handling
│   │   ├── error_handler.dart
│   │   ├── exceptions.dart
│   │   └── failures.dart
│   ├── extensions/           # Dart extensions
│   │   ├── async_value_extensions.dart
│   │   ├── context_extensions.dart
│   │   ├── date_extensions.dart
│   │   └── string_extensions.dart
│   ├── logging/              # Logging utilities
│   │   ├── app_logger.dart
│   │   └── riverpod_logger.dart
│   ├── network/              # Network layer
│   │   ├── api_client.dart
│   │   ├── network_info.dart
│   │   └── interceptors/
│   │       ├── auth_interceptor.dart
│   │       └── error_interceptor.dart
│   ├── providers/            # Global providers
│   │   ├── connectivity_provider.dart
│   │   └── permission_provider.dart
│   ├── responsive/           # Responsive utilities
│   │   ├── app_breakpoints.dart
│   │   └── responsive_utils.dart
│   ├── services/             # Core services
│   │   ├── connectivity_service.dart
│   │   ├── overlay_service.dart
│   │   ├── permission_service.dart
│   │   └── storage_service.dart
│   ├── theme/                # Theming
│   │   └── theme_provider.dart
│   └── utils/                # Utilities
│       ├── app_initializer.dart
│       ├── debouncer.dart
│       ├── typedefs.dart
│       └── validators.dart
├── features/                 # Feature modules (DDD)
│   ├── auth/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   ├── models/
│   │   │   └── repositories/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   ├── repositories/
│   │   │   └── usecases/
│   │   └── presentation/
│   │       ├── pages/
│   │       ├── providers/
│   │       └── widgets/
│   ├── home/
│   ├── profile/
│   ├── settings/
│   └── dev/                  # Developer tools
└── router/                   # Routing
    ├── app_router.dart
    ├── router_notifier.dart
    └── routes.dart
```

## 🛠️ Getting Started

### Prerequisites

- Flutter SDK 3.10.0+
- Dart SDK 3.0.0+

### Installation

1. **Clone the repository**

```bash
git clone <repository-url>
cd alter_template_flutter
```

2. **Install dependencies**

```bash
flutter pub get
```

3. **Create environment file**
Create `.env` file in the root:

```env
BASE_URL=https://api.example.com
API_KEY=your-api-key
ENVIRONMENT=development
```

4. **Run code generation**

```bash
dart run build_runner build --delete-conflicting-outputs
```

5. **Run the app**

```bash
flutter run
```

## 📖 Usage Examples

### State Management with Riverpod

```dart
// Define a provider with riverpod_annotation
@riverpod
class Counter extends _$Counter {
  @override
  int build() => 0;
  
  void increment() => state++;
}

// Use in widget
class MyWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(counterProvider);
    return Text('Count: $count');
  }
}
```

### API Calls with Error Handling

```dart
// Define repository
class UserRepository {
  final Dio _dio;
  
  FutureEither<User> getUser(String id) async {
    return ErrorHandler.handleAsync(() async {
      final response = await _dio.get('/users/$id');
      return User.fromJson(response.data);
    });
  }
}

// Use in provider
@riverpod
Future<User> user(UserRef ref, String id) async {
  final result = await ref.read(userRepositoryProvider).getUser(id);
  return result.fold(
    (failure) => throw failure,
    (user) => user,
  );
}
```

### Show Toasts from Providers

```dart
@riverpod
class AuthNotifier extends _$AuthNotifier {
  Future<void> login(String email, String password) async {
    final result = await _repository.login(email, password);
    
    result.fold(
      (failure) => OverlayService.showError(failure.message),
      (user) {
        OverlayService.showSuccess('Welcome back, ${user.name}!');
        // Navigate...
      },
    );
  }
}
```

### Navigation with Go Router

```dart
// Navigate to route
context.go(AppRoutes.home);

// Push route
context.push(AppRoutes.profile);

// Navigate with parameters
context.goNamed(
  'product',
  pathParameters: {'id': '123'},
  queryParameters: {'tab': 'reviews'},
);

// Go back
context.pop();
```

### Permissions

```dart
// Request permission
final granted = await ref.read(permissionNotifierProvider.notifier)
    .requestCamera();

if (granted) {
  // Take photo
}

// Check permission status
final status = await ref.read(cameraPermissionProvider.future);
if (status.isGranted) {
  // Permission already granted
}
```

### Form Validation

```dart
TextFormField(
  controller: _emailController,
  validator: Validators.email,
),

TextFormField(
  controller: _passwordController,
  validator: Validators.compose([
    Validators.required,
    Validators.minLength(8),
    Validators.strongPassword,
  ]),
),
```

### Responsive Design

```dart
// Get responsive value
final padding = ResponsiveUtils.value<double>(
  context,
  mobile: 16,
  tablet: 24,
  desktop: 32,
);

// Responsive widget
ResponsiveUtils.builder(
  context,
  mobile: MobileLayout(),
  tablet: TabletLayout(),
  desktop: DesktopLayout(),
)

// Check breakpoint
if (ResponsiveUtils.isMobile(context)) {
  // Mobile-specific logic
}
```

## 🧪 Testing

### Run all tests

```bash
flutter test
```

### Run specific test file

```bash
flutter test test/core/utils/validators_test.dart
```

### Run with coverage

```bash
flutter test --coverage
```

### What to Test

1. **Unit Tests**
   - Validators
   - Extensions
   - Use cases
   - Repositories (with mocks)
   - Providers

2. **Widget Tests**
   - Pages
   - Components
   - Forms

3. **Integration Tests**
   - User flows
   - Navigation
   - API integration

## 🔧 Code Generation

Run after modifying annotated classes:

```bash
# Generate once
dart run build_runner build --delete-conflicting-outputs

# Watch mode (auto-regenerate)
dart run build_runner watch --delete-conflicting-outputs
```

### Generated Files

- `*.g.dart` - Riverpod providers, JSON serialization, routes
- `*.freezed.dart` - Freezed data classes
- `lib/gen/` - Flutter Gen assets

## 📱 Supported Platforms

- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ Windows
- ✅ macOS
- ✅ Linux

## 🔐 Authentication Flow

1. User submits login credentials
2. API returns access & refresh tokens
3. Tokens stored in secure storage
4. Auth interceptor adds token to requests
5. On 401: Refresh token automatically
6. On refresh failure (400/401/403): Logout user

## 📦 Key Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| flutter_riverpod | ^3.0.3 | State management |
| go_router | ^17.0.0 | Navigation |
| dio | ^5.9.0 | HTTP client |
| retrofit | ^4.9.1 | API client |
| hive_ce | ^2.10.1 | Local database |
| freezed | ^3.2.3 | Data classes |
| flex_color_scheme | ^8.4.0 | Theming |
| fpdart | ^1.2.0 | Functional programming |

## 🤝 Contributing

1. Fork the repository
2. Create feature branch (`git checkout -b feature/amazing-feature`)
3. Commit changes (`git commit -m 'Add amazing feature'`)
4. Push to branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
