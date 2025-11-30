# Features

Feature modules following Domain-Driven Design (DDD) architecture.

## 📁 Structure

Each feature follows this structure:

```
features/
├── auth/                    # Authentication feature
│   ├── data/               # Data layer
│   │   ├── datasources/    # API and local data sources
│   │   ├── models/         # DTOs and data models
│   │   └── repositories/   # Repository implementations
│   ├── domain/             # Domain layer
│   │   ├── entities/       # Business entities
│   │   ├── repositories/   # Repository interfaces
│   │   └── usecases/       # Business logic
│   └── presentation/       # Presentation layer
│       ├── pages/          # Screen widgets
│       ├── widgets/        # Feature-specific widgets
│       └── providers/      # Feature state management
├── home/
├── profile/
├── settings/
├── splash/
└── dev/                    # Development utilities
```

---

## 🏗️ DDD Layers

### Domain Layer (Inner)

The core of each feature. Contains business logic with no dependencies on external packages.

```dart
// entities/user.dart
class User extends Equatable {
  final String id;
  final String email;
  final String name;
  final DateTime createdAt;

  const User({
    required this.id,
    required this.email,
    required this.name,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, email, name, createdAt];
}

// repositories/auth_repository.dart (interface)
abstract class AuthRepository {
  Future<Either<Failure, User>> login(String email, String password);
  Future<Either<Failure, User>> register(RegisterParams params);
  Future<Either<Failure, void>> logout();
  Future<Either<Failure, User>> getCurrentUser();
}

// usecases/login_usecase.dart
class LoginUseCase {
  final AuthRepository _repository;

  LoginUseCase(this._repository);

  Future<Either<Failure, User>> call(LoginParams params) {
    return _repository.login(params.email, params.password);
  }
}
```

### Data Layer (Outer)

Implements domain interfaces. Handles API calls, caching, and data transformation.

```dart
// models/user_dto.dart
@freezed
class UserDto with _$UserDto {
  const factory UserDto({
    required String id,
    required String email,
    required String name,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _UserDto;

  factory UserDto.fromJson(Map<String, dynamic> json) =>
      _$UserDtoFromJson(json);
}

extension UserDtoX on UserDto {
  User toDomain() => User(
    id: id,
    email: email,
    name: name,
    createdAt: createdAt,
  );
}

// datasources/auth_remote_datasource.dart
@RestApi()
abstract class AuthRemoteDataSource {
  factory AuthRemoteDataSource(Dio dio) = _AuthRemoteDataSource;

  @POST('/auth/login')
  Future<UserDto> login(@Body() LoginRequest request);

  @POST('/auth/register')
  Future<UserDto> register(@Body() RegisterRequest request);

  @POST('/auth/logout')
  Future<void> logout();
}

// repositories/auth_repository_impl.dart
@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;

  AuthRepositoryImpl(this._remoteDataSource, this._networkInfo);

  @override
  Future<Either<Failure, User>> login(String email, String password) async {
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    return ErrorHandler.handleAsync(() async {
      final dto = await _remoteDataSource.login(
        LoginRequest(email: email, password: password),
      );
      return dto.toDomain();
    });
  }
}
```

### Presentation Layer (Outer)

UI components and state management.

```dart
// providers/auth_provider.dart
@riverpod
class AuthNotifier extends _$AuthNotifier {
  @override
  FutureOr<User?> build() async {
    final repository = ref.watch(authRepositoryProvider);
    final result = await repository.getCurrentUser();
    return result.fold(
      (failure) => null,
      (user) => user,
    );
  }

  Future<void> login(String email, String password) async {
    state = const AsyncLoading();
    
    final repository = ref.read(authRepositoryProvider);
    final result = await repository.login(email, password);
    
    result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
        OverlayService.showError(failure.message);
      },
      (user) {
        state = AsyncData(user);
        OverlayService.showSuccess('Welcome back!');
      },
    );
  }
}

// pages/login_page.dart
class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authNotifierProvider);

    return Scaffold(
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              controller: _emailController,
              validator: Validators.email,
              decoration: InputDecoration(labelText: 'Email'),
            ),
            TextFormField(
              controller: _passwordController,
              validator: Validators.required,
              obscureText: true,
              decoration: InputDecoration(labelText: 'Password'),
            ),
            FilledButton(
              onPressed: authState.isLoading ? null : _login,
              child: authState.isLoading
                  ? CircularProgressIndicator()
                  : Text('Login'),
            ),
          ],
        ),
      ),
    );
  }

  void _login() {
    if (_formKey.currentState!.validate()) {
      ref.read(authNotifierProvider.notifier).login(
        _emailController.text,
        _passwordController.text,
      );
    }
  }
}
```

---

## 📦 Current Features

### 🔐 Auth
Authentication flow with login, register, and password recovery.

### 🏠 Home
Main dashboard after authentication.

### 👤 Profile
User profile viewing and editing.

### ⚙️ Settings
App settings including theme, notifications, and account management.

### 🌊 Splash
Initial loading screen with app initialization.

### 🛠️ Dev (Debug Only)
Development utilities for testing services and features.

---

## 🆕 Creating a New Feature

### 1. Create Directory Structure

```bash
mkdir -p lib/features/products/{data/{datasources,models,repositories},domain/{entities,repositories,usecases},presentation/{pages,widgets,providers}}
```

### 2. Create Domain Layer

```dart
// domain/entities/product.dart
class Product extends Equatable {
  final String id;
  final String name;
  final double price;
  final String imageUrl;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
  });

  @override
  List<Object?> get props => [id, name, price, imageUrl];
}

// domain/repositories/product_repository.dart
abstract class ProductRepository {
  Future<Either<Failure, List<Product>>> getProducts();
  Future<Either<Failure, Product>> getProduct(String id);
}
```

### 3. Create Data Layer

```dart
// data/models/product_dto.dart
@freezed
class ProductDto with _$ProductDto {
  const factory ProductDto({
    required String id,
    required String name,
    required double price,
    @JsonKey(name: 'image_url') required String imageUrl,
  }) = _ProductDto;

  factory ProductDto.fromJson(Map<String, dynamic> json) =>
      _$ProductDtoFromJson(json);
}

// data/datasources/product_remote_datasource.dart
@RestApi()
abstract class ProductRemoteDataSource {
  factory ProductRemoteDataSource(Dio dio) = _ProductRemoteDataSource;

  @GET('/products')
  Future<List<ProductDto>> getProducts();

  @GET('/products/{id}')
  Future<ProductDto> getProduct(@Path('id') String id);
}

// data/repositories/product_repository_impl.dart
@LazySingleton(as: ProductRepository)
class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource _remoteDataSource;

  ProductRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, List<Product>>> getProducts() async {
    return ErrorHandler.handleAsync(() async {
      final dtos = await _remoteDataSource.getProducts();
      return dtos.map((dto) => dto.toDomain()).toList();
    });
  }
}
```

### 4. Create Presentation Layer

```dart
// presentation/providers/products_provider.dart
@riverpod
Future<List<Product>> products(Ref ref) async {
  final repository = ref.watch(productRepositoryProvider);
  final result = await repository.getProducts();
  return result.fold(
    (failure) => throw failure,
    (products) => products,
  );
}

// presentation/pages/products_page.dart
class ProductsPage extends ConsumerWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(productsProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Products')),
      body: products.when(
        data: (items) => ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) => ProductCard(product: items[index]),
        ),
        loading: () => Center(child: CircularProgressIndicator()),
        error: (e, st) => ErrorView(error: e, onRetry: () => ref.refresh(productsProvider)),
      ),
    );
  }
}
```

### 5. Register Dependencies

```dart
// In injectable module
@module
abstract class ProductModule {
  @lazySingleton
  ProductRemoteDataSource productDataSource(Dio dio) =>
      ProductRemoteDataSource(dio);
}
```

### 6. Add Route

```dart
// router/routes.dart
@TypedGoRoute<ProductsRoute>(path: '/products')
class ProductsRoute extends GoRouteData with $ProductsRoute {
  const ProductsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const ProductsPage();
  }
}
```

### 7. Run Code Generation

```bash
flutter pub run build_runner build
```

---

## 📝 Best Practices

1. **Keep layers separate** - Domain should never import data or presentation
2. **Use interfaces** - Repository interfaces in domain, implementations in data
3. **Handle errors** - Use `Either<Failure, T>` for all repository methods
4. **Immutable entities** - Use `Equatable` or `freezed` for all models
5. **Feature isolation** - Features should not import from other features
6. **Shared code in core** - Put shared utilities in core module
