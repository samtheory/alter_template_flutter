# 🌐 Adding an API

How to connect to a backend API.

---

## Quick Reference

| File | Purpose |
|------|---------|
| `core/network/api/` | API service definitions |
| `features/*/data/datasources/` | Data sources using APIs |
| `features/*/data/repositories/` | Repositories combining sources |

---

## Step-by-Step: Add an API Endpoint

### Step 1: Create API Service

Create a Retrofit API service:

```dart
// lib/core/network/api/todo_api.dart

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'todo_api.g.dart';

@RestApi()
@lazySingleton
abstract class TodoApi {
  @factoryMethod
  factory TodoApi(Dio dio) = _TodoApi;

  @GET('/todos')
  Future<List<TodoDto>> getTodos();

  @GET('/todos/{id}')
  Future<TodoDto> getTodo(@Path('id') String id);

  @POST('/todos')
  Future<TodoDto> createTodo(@Body() CreateTodoDto todo);

  @PUT('/todos/{id}')
  Future<TodoDto> updateTodo(
    @Path('id') String id,
    @Body() UpdateTodoDto todo,
  );

  @DELETE('/todos/{id}')
  Future<void> deleteTodo(@Path('id') String id);
}
```

### Step 2: Create DTOs

Create data transfer objects:

```dart
// lib/features/todo/data/models/todo_dto.dart

import 'package:freezed_annotation/freezed_annotation.dart';

part 'todo_dto.freezed.dart';
part 'todo_dto.g.dart';

@freezed
class TodoDto with _$TodoDto {
  const factory TodoDto({
    required String id,
    required String title,
    required bool completed,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _TodoDto;

  factory TodoDto.fromJson(Map<String, dynamic> json) =>
      _$TodoDtoFromJson(json);
}

@freezed
class CreateTodoDto with _$CreateTodoDto {
  const factory CreateTodoDto({
    required String title,
  }) = _CreateTodoDto;

  factory CreateTodoDto.fromJson(Map<String, dynamic> json) =>
      _$CreateTodoDtoFromJson(json);
}
```

### Step 3: Create Domain Entity

```dart
// lib/features/todo/domain/entities/todo.dart

import 'package:freezed_annotation/freezed_annotation.dart';

part 'todo.freezed.dart';

@freezed
class Todo with _$Todo {
  const factory Todo({
    required String id,
    required String title,
    required bool completed,
    required DateTime createdAt,
  }) = _Todo;
}
```

### Step 4: Create Mapper

```dart
// lib/features/todo/data/mappers/todo_mapper.dart

import '../../domain/entities/todo.dart';
import '../models/todo_dto.dart';

extension TodoDtoMapper on TodoDto {
  Todo toEntity() => Todo(
        id: id,
        title: title,
        completed: completed,
        createdAt: createdAt,
      );
}
```

### Step 5: Create Repository

```dart
// lib/features/todo/data/repositories/todo_repository_impl.dart

import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/network/api/todo_api.dart';
import '../../domain/entities/todo.dart';
import '../../domain/repositories/todo_repository.dart';
import '../mappers/todo_mapper.dart';
import '../models/todo_dto.dart';

@LazySingleton(as: TodoRepository)
class TodoRepositoryImpl implements TodoRepository {
  TodoRepositoryImpl(this._api);

  final TodoApi _api;

  @override
  Future<Either<Failure, List<Todo>>> getTodos() async {
    try {
      final dtos = await _api.getTodos();
      final todos = dtos.map((dto) => dto.toEntity()).toList();
      return Right(todos);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Todo>> createTodo(String title) async {
    try {
      final dto = await _api.createTodo(CreateTodoDto(title: title));
      return Right(dto.toEntity());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
```

### Step 6: Create Provider

```dart
// lib/features/todo/presentation/providers/todo_provider.dart

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/di/injection.dart';
import '../../domain/entities/todo.dart';
import '../../domain/repositories/todo_repository.dart';

part 'todo_provider.g.dart';

@riverpod
Future<List<Todo>> todos(ref) async {
  final repo = getIt<TodoRepository>();
  final result = await repo.getTodos();
  return result.fold(
    (failure) => throw Exception(failure.message),
    (todos) => todos,
  );
}

@riverpod
class TodoNotifier extends _$TodoNotifier {
  @override
  Future<List<Todo>> build() => ref.watch(todosProvider.future);

  Future<void> addTodo(String title) async {
    final repo = getIt<TodoRepository>();
    await repo.createTodo(title);
    ref.invalidateSelf();
  }
}
```

### Step 7: Run Code Generation

```bash
dart run build_runner build --delete-conflicting-outputs
```

---

## Using in UI

```dart
class TodoPage extends ConsumerWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todosAsync = ref.watch(todosProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Todos')),
      body: todosAsync.when(
        data: (todos) => ListView.builder(
          itemCount: todos.length,
          itemBuilder: (context, index) {
            final todo = todos[index];
            return ListTile(
              title: Text(todo.title),
              leading: Icon(
                todo.completed
                    ? Icons.check_circle
                    : Icons.circle_outlined,
              ),
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddDialog(BuildContext context, WidgetRef ref) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('New Todo'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: 'Enter title'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              ref.read(todoNotifierProvider.notifier).addTodo(controller.text);
              Navigator.pop(context);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}
```

---

## Error Handling

### With Either

```dart
final result = await repository.getTodos();
result.fold(
  (failure) {
    // Handle error
    showToast(failure.message);
  },
  (todos) {
    // Handle success
    state = AsyncData(todos);
  },
);
```

### In Provider

```dart
@riverpod
Future<List<Todo>> todos(ref) async {
  final repo = getIt<TodoRepository>();
  final result = await repo.getTodos();
  
  return result.fold(
    (failure) => throw Exception(failure.message),
    (todos) => todos,
  );
}
```

---

## HTTP Methods

| Annotation | HTTP Method | Use Case |
|------------|-------------|----------|
| `@GET` | GET | Fetch data |
| `@POST` | POST | Create data |
| `@PUT` | PUT | Replace data |
| `@PATCH` | PATCH | Update partial data |
| `@DELETE` | DELETE | Remove data |

---

## Request Parameters

### Path Parameter

```dart
@GET('/users/{id}')
Future<User> getUser(@Path('id') String userId);
// /users/123
```

### Query Parameter

```dart
@GET('/users')
Future<List<User>> searchUsers(@Query('name') String name);
// /users?name=john
```

### Body

```dart
@POST('/users')
Future<User> createUser(@Body() CreateUserDto user);
// Sends JSON body
```

### Headers

```dart
@GET('/users')
@Headers({'Accept': 'application/json'})
Future<List<User>> getUsers();
```

---

**Next:** [05_STATE_MANAGEMENT.md](./05_STATE_MANAGEMENT.md) →
