// lib/config/api_config.dart
//
// ─────────────────────────────────────────────────────────────────────────────
//  LIBRA — API Configuration
//  Reads HOST, PORT and BASE_PATH from the .env file.
//  All values are static and resolved at startup (see main.dart).
// ─────────────────────────────────────────────────────────────────────────────

import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConfig {
  ApiConfig._();

  // ── Raw env values ────────────────────────────────────────────────────────
  static String get _host => dotenv.env['API_HOST'] ?? 'http://localhost';
  static String get _port => dotenv.env['API_PORT'] ?? '8080';
  static String get _basePath => dotenv.env['API_BASE_PATH'] ?? '/api';

  // ── Base URL ──────────────────────────────────────────────────────────────
  /// Full base URL: e.g. http://localhost:8080/api
  static String get baseUrl => '$_host:$_port$_basePath';

  // ── Auth endpoints ────────────────────────────────────────────────────────
  static String get loginEndpoint      => '$baseUrl/auth/login';
  static String get registerEndpoint   => '$baseUrl/auth/register';
  static String get refreshEndpoint    => '$baseUrl/auth/refresh';
  static String get logoutEndpoint     => '$baseUrl/auth/logout';

  // ── User endpoints ────────────────────────────────────────────────────────
  static String get meEndpoint         => '$baseUrl/users/me';
  static String get updateUserEndpoint => '$baseUrl/users/me';

  // ── Timeouts ──────────────────────────────────────────────────────────────
  static const Duration connectTimeout = Duration(seconds: 10);
  static const Duration receiveTimeout = Duration(seconds: 15);
}
