import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import '../error/failures.dart';

/// Common type definitions used across the app
/// 
/// ## Usage
/// ```dart
/// // In a repository
/// class UserRepository {
///   FutureEither<User> getUser(String id) async {
///     try {
///       final user = await _api.getUser(id);
///       return Right(user);
///     } catch (e) {
///       return Left(ServerFailure(message: e.toString()));
///     }
///   }
/// }
/// 
/// // In a use case
/// class GetUserUseCase {
///   final UserRepository _repository;
///   
///   FutureEither<User> call(String id) {
///     return _repository.getUser(id);
///   }
/// }
/// ```

/// Either type for synchronous operations
/// Left = Failure, Right = Success
typedef ResultEither<T> = Either<Failure, T>;

/// Either type for asynchronous operations
/// Left = Failure, Right = Success
typedef FutureEither<T> = Future<Either<Failure, T>>;

/// Either type for Unit (void) operations
typedef FutureVoid = FutureEither<Unit>;

/// Option type for nullable values
typedef ResultOption<T> = Option<T>;

/// Callback types
typedef AppVoidCallback = void Function();
typedef ValueCallback<T> = void Function(T value);
typedef AsyncCallback = Future<void> Function();
typedef AsyncValueCallback<T> = Future<void> Function(T value);

/// Builder types
typedef ItemBuilder<T> = Widget Function(BuildContext context, T item);
typedef IndexedItemBuilder<T> = Widget Function(
  BuildContext context,
  T item,
  int index,
);

/// Predicate types
typedef Predicate<T> = bool Function(T value);
typedef AsyncPredicate<T> = Future<bool> Function(T value);

/// Mapper types
typedef Mapper<T, R> = R Function(T value);
typedef AsyncMapper<T, R> = Future<R> Function(T value);

/// JSON types
typedef JsonMap = Map<String, dynamic>;
typedef JsonList = List<Map<String, dynamic>>;
typedef FromJson<T> = T Function(JsonMap json);
typedef ToJson<T> = JsonMap Function(T value);
