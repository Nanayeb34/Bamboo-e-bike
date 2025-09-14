import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';

class DioClient {
  DioClient({String? baseUrl, String? authToken})
      : _dio = Dio(
          BaseOptions(
            baseUrl: baseUrl ?? _resolveBaseUrl(),
            connectTimeout: const Duration(seconds: 8),
            receiveTimeout: const Duration(seconds: 20),
            sendTimeout: const Duration(seconds: 20),
          ),
        ) {
    _dio.interceptors.addAll([
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          if (authToken != null && authToken.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $authToken';
          }
          return handler.next(options);
        },
        onError: (e, handler) {
          return handler.next(e);
        },
      ),
      RetryInterceptor(
        dio: _dio,
        logPrint: (obj) {},
        retries: 3,
        retryDelays: const [
          Duration(milliseconds: 300),
          Duration(seconds: 1),
          Duration(seconds: 2),
        ],
      ),
    ]);
  }

  static String _resolveBaseUrl() {
    // Use 10.0.2.2 for Android emulator to reach host machine
    if (Platform.isAndroid) return 'http://10.0.2.2:4000';
    return 'http://localhost:4000';
  }

  final Dio _dio;

  Dio get dio => _dio;
}
