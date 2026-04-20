// import 'package:aljadco_open_balance/core/utils/utils.dart';
// import 'package:dio/dio.dart';
// import '../local/casheHelper.dart';
//
// class DioService {
//   DioService._privateConstructor();
//
//   static final DioService _instance = DioService._privateConstructor();
//
//   factory DioService() {
//     return _instance;
//   }
//
//   Dio? _dio;
//   String aljadco_base_url = '${Utils.base_url}';
//
//   Future<void> initDio() async {
//     if (_dio != null) return;
//
//     await getBaseUrl();
//     _dio = Dio(
//       BaseOptions(
//         baseUrl: aljadco_base_url,
//         headers: {
//           'Content-Type': 'application/json',
//         },
//         receiveDataWhenStatusError: true,
//       ),
//     );
//     // Add this inside initDio() in dio_service.dart
//     _dio!.interceptors.add(InterceptorsWrapper(
//       onRequest: (options, handler) {
//         print('--> ${options.method} ${options.uri}');
//         print('Body: ${options.data}');
//         return handler.next(options);
//       },
//       onResponse: (response, handler) {
//         print('<-- ${response.statusCode} ${response.requestOptions.path}');
//         return handler.next(response);
//       },
//       onError: (DioException e, handler) {
//         print('ERROR[${e.response?.statusCode}] => PATH: ${e.requestOptions.path}');
//         // You can even show a global Toast here for common errors like 401
//         return handler.next(e);
//       },
//     ));
//   }
//
//   Future<void> getBaseUrl() async {
//     var baseUrl = await AuthLocalDataSource.getUser(boxName: 'base_url');
//     if (baseUrl != null) {
//       Utils.base_url = baseUrl['base_url'] as String;
//       aljadco_base_url = '${Utils.base_url}';
//     }
//   }
//
//   // Method to update base URL dynamically
//   Future<void> setBaseUrl(String newBaseUrl) async {
//     Utils.base_url = newBaseUrl;
//     aljadco_base_url = '$newBaseUrl';
//     _dio?.options.baseUrl =
//         aljadco_base_url; // Update base URL for existing Dio instance
//     await AuthLocalDataSource.saveUser(
//         boxName: 'base_url', data: {'base_url': newBaseUrl});
//   }
//
//   Dio get dio {
//     if (_dio == null) {
//       throw Exception(
//           'DioService must be initialized with initDio() before use.');
//     }
//     return _dio!;
//   }
//
//   Future<Response> getData({
//     required String url,
//     Map<String, dynamic>? query,
//     String? token, // Optional token parameter
//   }) async {
//     await initDio();
//     await setHeaders(token: token);
//     try {
//       return await dio.get(url, queryParameters: query);
//     } catch (e) {
//       rethrow;
//     }
//   }
//
//   Future<Response> postData({
//     required String url,
//     dynamic data,
//     var onReceiveProgress,
//     Map<String, dynamic>? query,
//     String? token, // Optional token parameter
//   }) async {
//     await initDio();
//     await setHeaders(token: token);
//     try {
//       return await dio.post(
//         url,
//         data: data,
//         queryParameters: query,
//         onReceiveProgress: onReceiveProgress,
//       );
//     } catch (e) {
//       rethrow;
//     }
//   }
//
//   Future<Response> putData({
//     required String url,
//     dynamic data,
//     Map<String, dynamic>? query,
//     String? token, // Optional token parameter
//   }) async {
//     await initDio();
//     await setHeaders(token: token);
//     try {
//       return await dio.put(
//         url,
//         queryParameters: query,
//         data: data,
//       );
//     } catch (e) {
//       rethrow;
//     }
//   }
//
//   Future<Response> deleteData({
//     required String url,
//     dynamic data,
//     Map<String, dynamic>? query,
//     String? token, // Optional token parameter
//   }) async {
//     await initDio();
//     await setHeaders(token: token);
//     try {
//       return await dio.delete(
//         url,
//         queryParameters: query,
//         data: data,
//       );
//     } catch (e) {
//       rethrow;
//     }
//   }
//
//   Future<void> setHeaders({String? token}) async {
//     if (token != null) {
//       dio.options.headers = {
//         'Content-Type': 'application/json',
//         'Authorization': 'Bearer $token',
//       };
//     } else {
//       final userData = await AuthLocalDataSource.getUser(boxName: 'user');
//       final cachedToken = userData?['AccessToken'];
//       dio.options.headers = {
//         'Content-Type': 'application/json',
//         'Authorization': cachedToken != null ? 'Bearer $cachedToken' : '',
//       };
//     }
//   }
// }

import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:dio/dio.dart';
import '../local/casheHelper.dart';

/// Model to hold a captured request/response snapshot for diagnostics
class ApiRequestLog {
  final String method;
  final String url;
  final dynamic requestBody;
  final int? statusCode;
  final dynamic responseBody;
  final String? errorMessage;
  final DateTime timestamp;

  ApiRequestLog({
    required this.method,
    required this.url,
    this.requestBody,
    this.statusCode,
    this.responseBody,
    this.errorMessage,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
    'method': method,
    'url': url,
    'request_body': requestBody?.toString(),
    'status_code': statusCode,
    'response_body': responseBody?.toString(),
    'error': errorMessage,
    'timestamp': timestamp.toIso8601String(),
  };

  @override
  String toString() =>
      '[${timestamp.toIso8601String()}] $method $url => ${statusCode ?? errorMessage}';
}

class DioService {
  DioService._privateConstructor();

  static final DioService _instance = DioService._privateConstructor();

  factory DioService() {
    return _instance;
  }

  Dio? _dio;
  String aljadco_base_url = '${Utils.base_url}';

  /// ✅ Stores the last N API request logs — safe to read from SmartAssistant
  /// without touching any other files.
  static const int _maxLogSize = 3;
  final List<ApiRequestLog> _recentRequests = [];

  /// Public getter — read from SmartAssistantCubit like:
  ///   DioService().recentRequests
  List<ApiRequestLog> get recentRequests => List.unmodifiable(_recentRequests);

  /// Returns the last error message from recent requests, if any.
  String? get lastApiError {
    try {
      final errorLog = _recentRequests.lastWhere(
            (r) => r.errorMessage != null || (r.statusCode != null && r.statusCode! >= 400),
        orElse: () => throw StateError('none'),
      );
      return errorLog.errorMessage ?? 'HTTP ${errorLog.statusCode} on ${errorLog.url}';
    } catch (_) {
      return null;
    }
  }

  void _addLog(ApiRequestLog log) {
    _recentRequests.add(log);
    if (_recentRequests.length > _maxLogSize) {
      _recentRequests.removeAt(0); // keep only last N
    }
  }

  Future<void> initDio() async {
    if (_dio != null) return;

    await getBaseUrl();
    _dio = Dio(
      BaseOptions(
        baseUrl: aljadco_base_url,
        headers: {
          'Content-Type': 'application/json',
        },
        receiveDataWhenStatusError: true,
      ),
    );

    _dio!.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        print('--> ${options.method} ${options.uri}');
        print('Body: ${options.data}');
        // Store pending log; it will be completed in onResponse/onError
        options.extra['_log_start'] = DateTime.now();
        options.extra['_log_body'] = options.data;
        return handler.next(options);
      },
      onResponse: (response, handler) {
        print('<-- ${response.statusCode} ${response.requestOptions.path}');
        _addLog(ApiRequestLog(
          method: response.requestOptions.method,
          url: response.requestOptions.uri.toString(),
          requestBody: response.requestOptions.extra['_log_body'],
          statusCode: response.statusCode,
          responseBody: response.data,
          errorMessage: null,
          timestamp: response.requestOptions.extra['_log_start'] as DateTime? ?? DateTime.now(),
        ));
        return handler.next(response);
      },
      onError: (DioException e, handler) {
        print('ERROR[${e.response?.statusCode}] => PATH: ${e.requestOptions.path}');
        _addLog(ApiRequestLog(
          method: e.requestOptions.method,
          url: e.requestOptions.uri.toString(),
          requestBody: e.requestOptions.extra['_log_body'],
          statusCode: e.response?.statusCode,
          responseBody: e.response?.data,
          errorMessage: e.message,
          timestamp: e.requestOptions.extra['_log_start'] as DateTime? ?? DateTime.now(),
        ));
        return handler.next(e);
      },
    ));
  }

  Future<void> getBaseUrl() async {
    var baseUrl = await AuthLocalDataSource.getUser(boxName: 'base_url');
    if (baseUrl != null) {
      Utils.base_url = baseUrl['base_url'] as String;
      aljadco_base_url = '${Utils.base_url}';
    }
  }

  Future<void> setBaseUrl(String newBaseUrl) async {
    Utils.base_url = newBaseUrl;
    aljadco_base_url = '$newBaseUrl';
    _dio?.options.baseUrl = aljadco_base_url;
    await AuthLocalDataSource.saveUser(
        boxName: 'base_url', data: {'base_url': newBaseUrl});
  }

  Dio get dio {
    if (_dio == null) {
      throw Exception(
          'DioService must be initialized with initDio() before use.');
    }
    return _dio!;
  }

  Future<Response> getData({
    required String url,
    Map<String, dynamic>? query,
    String? token,
  }) async {
    await initDio();
    await setHeaders(token: token);
    try {
      return await dio.get(url, queryParameters: query);
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> postData({
    required String url,
    dynamic data,
    var onReceiveProgress,
    Map<String, dynamic>? query,
    String? token,
  }) async {
    await initDio();
    await setHeaders(token: token);
    try {
      return await dio.post(
        url,
        data: data,
        queryParameters: query,
        onReceiveProgress: onReceiveProgress,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> putData({
    required String url,
    dynamic data,
    Map<String, dynamic>? query,
    String? token,
  }) async {
    await initDio();
    await setHeaders(token: token);
    try {
      return await dio.put(url, queryParameters: query, data: data);
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> deleteData({
    required String url,
    dynamic data,
    Map<String, dynamic>? query,
    String? token,
  }) async {
    await initDio();
    await setHeaders(token: token);
    try {
      return await dio.delete(url, queryParameters: query, data: data);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> setHeaders({String? token}) async {
    if (token != null) {
      dio.options.headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };
    } else {
      final userData = await AuthLocalDataSource.getUser(boxName: 'user');
      final cachedToken = userData?['AccessToken'];
      dio.options.headers = {
        'Content-Type': 'application/json',
        'Authorization': cachedToken != null ? 'Bearer $cachedToken' : '',
      };
    }
  }
}
