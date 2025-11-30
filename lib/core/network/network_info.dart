import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

/// Network information service
/// 
/// Checks for network connectivity and internet access.
/// 
/// ## Usage
/// ```dart
/// final networkInfo = NetworkInfo();
/// 
/// // Check if connected to internet
/// if (await networkInfo.isConnected) {
///   // Make API call
/// }
/// 
/// // Listen to connectivity changes
/// networkInfo.onConnectivityChanged.listen((result) {
///   print('Connectivity changed: $result');
/// });
/// ```
class NetworkInfo {
  final Connectivity _connectivity;
  final InternetConnection _internetConnection;

  NetworkInfo({
    Connectivity? connectivity,
    InternetConnection? internetConnection,
  })  : _connectivity = connectivity ?? Connectivity(),
        _internetConnection = internetConnection ?? InternetConnection();

  /// Check if device has internet connection
  /// 
  /// Returns `true` if device can reach the internet
  Future<bool> get isConnected async {
    final result = await _internetConnection.hasInternetAccess;
    return result;
  }

  /// Get current connectivity status
  Future<List<ConnectivityResult>> get connectivityResult async {
    return await _connectivity.checkConnectivity();
  }

  /// Stream of connectivity changes
  Stream<List<ConnectivityResult>> get onConnectivityChanged {
    return _connectivity.onConnectivityChanged;
  }

  /// Check if connected to WiFi
  Future<bool> get isWifi async {
    final result = await _connectivity.checkConnectivity();
    return result.contains(ConnectivityResult.wifi);
  }

  /// Check if connected to mobile data
  Future<bool> get isMobile async {
    final result = await _connectivity.checkConnectivity();
    return result.contains(ConnectivityResult.mobile);
  }

  /// Check if no connection
  Future<bool> get isDisconnected async {
    final result = await _connectivity.checkConnectivity();
    return result.contains(ConnectivityResult.none);
  }
}
