import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

class ConnectivityService {
  ConnectivityService._();

  static final Connectivity _connectivity = Connectivity();

  static final StreamController<bool> _controller =
  StreamController<bool>.broadcast();

  static bool _isConnected = true;
  static bool get isConnected => _isConnected;

  static Stream<bool> get connectionStream => _controller.stream;

  /// Init service
  static Future<void> init() async {
    final result = await _connectivity.checkConnectivity();

    _updateStatus(result);

    _connectivity.onConnectivityChanged.listen((result) {
      _updateStatus(result);
    });
  }

  static void _updateStatus(List<ConnectivityResult> results) {
    final connected = results.any(
          (r) => r != ConnectivityResult.none,
    );

    _isConnected = connected;
    _controller.add(connected);
  }

  /// Manual check
  static Future<bool> hasConnection() async {
    final result = await _connectivity.checkConnectivity();

    return result.any((r) => r != ConnectivityResult.none);
  }

  static void dispose() {
    _controller.close();
  }
}