import 'dart:async';

/// Debouncer for preventing rapid successive calls
/// 
/// ## Usage
/// ```dart
/// final debouncer = Debouncer(milliseconds: 500);
/// 
/// // In a search field
/// TextField(
///   onChanged: (value) {
///     debouncer.run(() {
///       // This will only execute after 500ms of inactivity
///       searchProducts(value);
///     });
///   },
/// )
/// 
/// // Don't forget to dispose when done
/// @override
/// void dispose() {
///   debouncer.dispose();
///   super.dispose();
/// }
/// ```
class Debouncer {
  final int milliseconds;
  Timer? _timer;

  Debouncer({this.milliseconds = 300});

  /// Run the action after the debounce delay
  void run(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(Duration(milliseconds: milliseconds), action);
  }

  /// Cancel any pending action
  void cancel() {
    _timer?.cancel();
    _timer = null;
  }

  /// Dispose the debouncer
  void dispose() {
    cancel();
  }

  /// Check if debouncer is active
  bool get isActive => _timer?.isActive ?? false;
}

/// Throttler for limiting execution rate
/// 
/// Unlike debouncer, throttler executes immediately and then
/// ignores subsequent calls for a period.
/// 
/// ## Usage
/// ```dart
/// final throttler = Throttler(milliseconds: 1000);
/// 
/// // In a button
/// ElevatedButton(
///   onPressed: () {
///     throttler.run(() {
///       // This will execute immediately but ignore
///       // clicks for the next 1 second
///       submitForm();
///     });
///   },
///   child: Text('Submit'),
/// )
/// ```
class Throttler {
  final int milliseconds;
  Timer? _timer;
  bool _canRun = true;

  Throttler({this.milliseconds = 1000});

  /// Run the action immediately if not throttled
  void run(VoidCallback action) {
    if (_canRun) {
      _canRun = false;
      action();
      _timer = Timer(Duration(milliseconds: milliseconds), () {
        _canRun = true;
      });
    }
  }

  /// Reset the throttler
  void reset() {
    _timer?.cancel();
    _timer = null;
    _canRun = true;
  }

  /// Dispose the throttler
  void dispose() {
    reset();
  }

  /// Check if throttler can run
  bool get canRun => _canRun;
}

/// Callback type alias
typedef VoidCallback = void Function();
