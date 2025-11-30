import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// AsyncValue extensions for easier UI handling
extension AsyncValueExtension<T> on AsyncValue<T> {
  /// Map AsyncValue to Widget with loading, error, and data states
  Widget whenWidget({
    required Widget Function(T data) data,
    Widget Function()? loading,
    Widget Function(Object error, StackTrace stackTrace)? error,
    bool skipLoadingOnReload = false,
    bool skipLoadingOnRefresh = true,
    bool skipError = false,
  }) {
    return when(
      data: data,
      loading: loading ?? () => const Center(child: CircularProgressIndicator()),
      error: error ??
          (err, stack) => Center(
                child: Text('Error: $err'),
              ),
      skipLoadingOnReload: skipLoadingOnReload,
      skipLoadingOnRefresh: skipLoadingOnRefresh,
      skipError: skipError,
    );
  }

  /// Map AsyncValue to Widget with shimmer loading effect
  Widget whenWidgetWithShimmer({
    required Widget Function(T data) data,
    required Widget shimmer,
    Widget Function(Object error, StackTrace stackTrace)? error,
    bool skipLoadingOnReload = false,
    bool skipLoadingOnRefresh = true,
    bool skipError = false,
  }) {
    return when(
      data: data,
      loading: () => shimmer,
      error: error ??
          (err, stack) => Center(
                child: Text('Error: $err'),
              ),
      skipLoadingOnReload: skipLoadingOnReload,
      skipLoadingOnRefresh: skipLoadingOnRefresh,
      skipError: skipError,
    );
  }

  /// Check if value is loading for the first time (no previous data)
  bool get isInitialLoading => isLoading && !hasValue;

  /// Check if value is refreshing (has previous data)
  bool get isRefreshing => isLoading && hasValue;

  /// Get value or null
  T? get valueOrNull => hasValue ? value : null;

  /// Map data or return default
  R mapOrDefault<R>(R Function(T data) mapper, R defaultValue) {
    if (hasValue) {
      return mapper(value as T);
    }
    return defaultValue;
  }
}

/// AsyncValue list extensions
extension AsyncValueListExtension<T> on AsyncValue<List<T>> {
  /// Check if list is empty
  bool get isEmpty => valueOrNull?.isEmpty ?? true;

  /// Check if list is not empty
  bool get isNotEmpty => !isEmpty;

  /// Get list length or 0
  int get length => valueOrNull?.length ?? 0;
}
