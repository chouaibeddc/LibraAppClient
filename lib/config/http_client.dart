// lib/config/http_client.dart
//
// ─────────────────────────────────────────────────────────────────────────────
//  LIBRA — Dio HTTP Client
//  Singleton Dio instance with:
//    • Base URL from ApiConfig
//    • Timeout configuration
//    • Auth interceptor (attaches Bearer token from secure storage)
//    • Error normalisation
// ─────────────────────────────────────────────────────────────────────────────

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'api_config.dart';

class HttpClient {
  HttpClient._();

  static final Dio _dio = _buildDio();
  static Dio get instance => _dio;

  static const _storage = FlutterSecureStorage();
  static const _tokenKey = 'access_token';

  static Dio _buildDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConfig.baseUrl,
        connectTimeout: ApiConfig.connectTimeout,
        receiveTimeout: ApiConfig.receiveTimeout,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // ── Interceptors ──────────────────────────────────────────────────────
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Attach JWT if it exists
          final token = await _storage.read(key: _tokenKey);
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onError: (error, handler) {
          // Normalise common error codes here if needed
          return handler.next(error);
        },
      ),
    );

    // ── Log interceptor (disable in production) ───────────────────────────
    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        logPrint: (obj) => debugPrint(obj.toString()),
      ),
    );

    return dio;
  }

  // ── Token helpers ─────────────────────────────────────────────────────────
  static Future<void> saveToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }

  static Future<void> clearToken() async {
    await _storage.delete(key: _tokenKey);
  }

  static Future<String?> getToken() async {
    return _storage.read(key: _tokenKey);
  }
}

// Needed for LogInterceptor debugPrint without importing dart:developer everywhere
void debugPrint(String message) {
  // ignore: avoid_print
  print(message);
}
