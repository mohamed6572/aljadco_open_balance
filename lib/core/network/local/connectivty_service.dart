import 'dart:async';
import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';

class ConnectivityService {
  static final ConnectivityService _instance = ConnectivityService._internal();
  factory ConnectivityService() => _instance;

  ConnectivityService._internal() {
    _init();
  }

  final Connectivity _connectivity = Connectivity();
  final StreamController<bool> _connectionChangeController = StreamController<bool>.broadcast();

  bool hasConnection = true;

  Stream<bool> get connectionChange => _connectionChangeController.stream;

  void _init() async {
    _connectivity.onConnectivityChanged.listen((List<ConnectivityResult> results) async {
      await _updateConnectionStatus(results);
    });

    // تحقق أول مرة عند التشغيل
    final initialResults = await _connectivity.checkConnectivity();
    await _updateConnectionStatus(initialResults);
  }

  /// دالة للتحقق اليدوي الفوري
  /// يمكنك استدعاؤها هكذا: bool isOnline = await ConnectivityService().checkNow();
  Future<bool> checkNow() async {
    final results = await _connectivity.checkConnectivity();
    await _updateConnectionStatus(results);
    return hasConnection;
  }

  Future<void> _updateConnectionStatus(List<ConnectivityResult> results) async {
    bool previousConnection = hasConnection;

    if (results.contains(ConnectivityResult.none)) {
      hasConnection = false;
    } else {
      hasConnection = await _checkInternet();
    }

    // نحدث الـ Stream فقط إذا تغيرت الحالة
    if (previousConnection != hasConnection) {
      _connectionChangeController.add(hasConnection);
    }
  }

  Future<bool> _checkInternet() async {
    try {
      // نتحقق من google.com بمهلة زمنية قصيرة
      final result = await InternetAddress.lookup('google.com')
          .timeout(const Duration(seconds: 3));
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    } on TimeoutException catch (_) {
      return false;
    } catch (_) {
      return false;
    }
  }

  void dispose() {
    _connectionChangeController.close();
  }
}