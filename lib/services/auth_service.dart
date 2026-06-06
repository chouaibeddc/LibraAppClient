// lib/services/auth_service.dart
//
// ─────────────────────────────────────────────────────────────────────────────
//  LIBRA — Auth Service
//  All authentication-related API calls live here.
//  Consumed by screens via AuthNotifier (Riverpod provider).
//
//  ┌─────────────────────────────────────────────────────────────────────────┐
//  │  BACKEND ROUTES NEEDED (Go / Gin)                                        │
//  │                                                                           │
//  │  POST   /api/auth/login                                                   │
//  │    Body:    { email, password }                                            │
//  │    Returns: { access_token, refresh_token, user }                         │
//  │                                                                           │
//  │  POST   /api/auth/register                                                │
//  │    Body:    { full_name, email, phone, birthday, password }               │
//  │    Returns: { access_token, refresh_token, user }  OR  201 + user        │
//  │                                                                           │
//  │  POST   /api/auth/logout                            (requires Auth header)│
//  │    Body:    {}                                                             │
//  │    Returns: 200 OK                                                        │
//  │                                                                           │
//  │  POST   /api/auth/refresh                                                 │
//  │    Body:    { refresh_token }                                              │
//  │    Returns: { access_token }                                               │
//  └─────────────────────────────────────────────────────────────────────────┘
// ─────────────────────────────────────────────────────────────────────────────

import 'package:dio/dio.dart';
import '../config/api_config.dart';
import '../config/http_client.dart';
import '../models/user_model.dart';

class AuthService {
  final Dio _dio = HttpClient.instance;

  // ── Login ─────────────────────────────────────────────────────────────────
  /// POST /api/auth/login
  Future<AuthResponse> login(LoginRequest req) async {
    try {
      final response = await _dio.post(
        ApiConfig.loginEndpoint,
        data: req.toJson(),
      );
      final authResponse = AuthResponse.fromJson(
        response.data as Map<String, dynamic>,
      );
      // Persist token so every subsequent request includes it automatically
      await HttpClient.saveToken(authResponse.accessToken);
      return authResponse;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // ── Register ──────────────────────────────────────────────────────────────
  /// POST /api/auth/register
  Future<AuthResponse> register(RegisterRequest req) async {
    try {
      final response = await _dio.post(
        ApiConfig.registerEndpoint,
        data: req.toJson(),
      );
      final authResponse = AuthResponse.fromJson(
        response.data as Map<String, dynamic>,
      );
      await HttpClient.saveToken(authResponse.accessToken);
      return authResponse;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // ── Logout ────────────────────────────────────────────────────────────────
  /// POST /api/auth/logout
  Future<void> logout() async {
    try {
      await _dio.post(ApiConfig.logoutEndpoint);
    } finally {
      // Always clear local token even if server request fails
      await HttpClient.clearToken();
    }
  }

  // ── Error mapping ─────────────────────────────────────────────────────────
  Exception _handleError(DioException e) {
    final statusCode = e.response?.statusCode;
    final message = e.response?.data?['error'] as String? ??
        e.response?.data?['message'] as String?;

    if (statusCode == 401) {
      return AuthException(message ?? 'Invalid email or password.');
    }
    if (statusCode == 409) {
      return AuthException(message ?? 'An account with this email already exists.');
    }
    if (statusCode == 422) {
      return AuthException(message ?? 'Please check your input and try again.');
    }
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return AuthException('Connection timed out. Please try again.');
    }
    return AuthException(message ?? 'Something went wrong. Please try again.');
  }
}

class AuthException implements Exception {
  final String message;
  AuthException(this.message);

  @override
  String toString() => message;
}
