import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:shopping_store/utils/helpers/helper_functions.dart';

/// Manages network connectivity and provides methods to check online status.
class NetworkManager extends GetxController {
  static NetworkManager get instance => Get.find();

  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<ConnectivityResult> _connectivitySubscription;

  /// Observable connection status
  final Rx<ConnectivityResult> connectionStatus = ConnectivityResult.none.obs;

  @override
  void onInit() {
    super.onInit();

    // Subscribe to connectivity changes
    _connectivitySubscription =
        _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);

    // Initial check
    _initConnectivity();
  }

  /// Initial connectivity check
  Future<void> _initConnectivity() async {
    try {
      final result = await _connectivity.checkConnectivity();
      _updateConnectionStatus(result); // pass single ConnectivityResult
    } on PlatformException catch (e) {
      HkHelperFunctions.warningSnackBar(
          title: 'Failed to check connectivity: ${e.message}');
    }
  }

  /// Updates the connection status and shows a warning if no internet
  void _updateConnectionStatus(ConnectivityResult result) {
    connectionStatus.value = result;

    if (result == ConnectivityResult.none) {
      HkHelperFunctions.warningSnackBar(title: 'No Internet Connection');
    }
  }

  /// Returns true if device is connected to any network
  Future<bool> isConnected() async {
    try {
      final result = await _connectivity.checkConnectivity();
      return result != ConnectivityResult.none;
    } on PlatformException {
      return false;
    }
  }

  @override
  void onClose() {
    _connectivitySubscription.cancel();
    super.onClose();
  }
}
