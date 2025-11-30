import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

import '../logging/app_logger.dart';

/// Connectivity service for monitoring network status
/// 
/// ## Usage
/// ```dart
/// final service = ConnectivityService();
/// 
/// // Listen to changes
/// service.onStatusChange.listen((hasInternet) {
///   if (hasInternet) {
///     print('Connected to internet');
///   } else {
///     print('No internet connection');
///   }
/// });
/// 
/// // Check current status
/// final isConnected = await service.hasInternetAccess;
/// 
/// // Get connection type
/// final type = await service.connectionType;
/// ```
class ConnectivityService {
  final Connectivity _connectivity;
  final InternetConnection _internetConnection;

  StreamController<bool>? _statusController;
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  StreamSubscription<InternetStatus>? _internetSubscription;

  bool _lastKnownStatus = true;

  ConnectivityService({
    Connectivity? connectivity,
    InternetConnection? internetConnection,
  })  : _connectivity = connectivity ?? Connectivity(),
        _internetConnection = internetConnection ?? InternetConnection();

  /// Stream of internet connectivity status changes
  Stream<bool> get onStatusChange {
    _statusController ??= StreamController<bool>.broadcast();
    _startListening();
    return _statusController!.stream;
  }

  /// Check if device has internet access
  Future<bool> get hasInternetAccess async {
    try {
      return await _internetConnection.hasInternetAccess;
    } catch (e) {
      AppLogger.error('Error checking internet access', error: e);
      return false;
    }
  }

  /// Get current connection type
  Future<ConnectionType> get connectionType async {
    final result = await _connectivity.checkConnectivity();
    
    if (result.contains(ConnectivityResult.wifi)) {
      return ConnectionType.wifi;
    } else if (result.contains(ConnectivityResult.mobile)) {
      return ConnectionType.mobile;
    } else if (result.contains(ConnectivityResult.ethernet)) {
      return ConnectionType.ethernet;
    } else if (result.contains(ConnectivityResult.vpn)) {
      return ConnectionType.vpn;
    } else if (result.contains(ConnectivityResult.bluetooth)) {
      return ConnectionType.bluetooth;
    } else {
      return ConnectionType.none;
    }
  }

  /// Check if connected via WiFi
  Future<bool> get isWifi async {
    final result = await _connectivity.checkConnectivity();
    return result.contains(ConnectivityResult.wifi);
  }

  /// Check if connected via mobile data
  Future<bool> get isMobile async {
    final result = await _connectivity.checkConnectivity();
    return result.contains(ConnectivityResult.mobile);
  }

  /// Start listening to connectivity changes
  void _startListening() {
    // Listen to connectivity changes
    _connectivitySubscription ??= _connectivity.onConnectivityChanged.listen(
      (results) async {
        // When connectivity changes, check internet access
        final hasInternet = await hasInternetAccess;
        _updateStatus(hasInternet);
      },
    );

    // Listen to internet status changes
    _internetSubscription ??= _internetConnection.onStatusChange.listen(
      (status) {
        final hasInternet = status == InternetStatus.connected;
        _updateStatus(hasInternet);
      },
    );
  }

  /// Update and broadcast status if changed
  void _updateStatus(bool hasInternet) {
    if (hasInternet != _lastKnownStatus) {
      _lastKnownStatus = hasInternet;
      _statusController?.add(hasInternet);
      
      if (hasInternet) {
        AppLogger.info('Internet connection restored');
      } else {
        AppLogger.warning('Internet connection lost');
      }
    }
  }

  /// Dispose resources
  void dispose() {
    _connectivitySubscription?.cancel();
    _internetSubscription?.cancel();
    _statusController?.close();
    _connectivitySubscription = null;
    _internetSubscription = null;
    _statusController = null;
  }
}

/// Connection type enum
enum ConnectionType {
  wifi,
  mobile,
  ethernet,
  vpn,
  bluetooth,
  none,
}
