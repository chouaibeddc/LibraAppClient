// lib/models/user_model.dart
//
// ─────────────────────────────────────────────────────────────────────────────
//  LIBRA — User Model
//  Mirrors the Go User struct / user_ table exactly.
// ─────────────────────────────────────────────────────────────────────────────

class UserModel {
  final String idUser;
  final String fullName;
  final DateTime birthday;
  final String email;
  final String phone;
  final DateTime createdAt;
  final DateTime? verifiedAt;
  final String status;
  final String? idManager;

  const UserModel({
    required this.idUser,
    required this.fullName,
    required this.birthday,
    required this.email,
    required this.phone,
    required this.createdAt,
    this.verifiedAt,
    required this.status,
    this.idManager,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      idUser: json['id_user'] as String,
      fullName: json['full_name'] as String,
      birthday: DateTime.parse(json['birthday'] as String),
      email: json['email'] as String,
      phone: json['phone'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      verifiedAt: json['verified_at'] != null
          ? DateTime.parse(json['verified_at'] as String)
          : null,
      status: json['status'] as String,
      idManager: json['id_manager'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id_user': idUser,
        'full_name': fullName,
        'birthday': birthday.toIso8601String().split('T').first, // date only
        'email': email,
        'phone': phone,
        'created_at': createdAt.toIso8601String(),
        'verified_at': verifiedAt?.toIso8601String(),
        'status': status,
        'id_manager': idManager,
      };
}

// ── Request payloads ──────────────────────────────────────────────────────────

class LoginRequest {
  final String email;
  final String password;

  const LoginRequest({required this.email, required this.password});

  Map<String, dynamic> toJson() => {
        'email': email,
        'password': password,
      };
}

class RegisterRequest {
  final String fullName;
  final String email;
  final String phone;
  final String birthday; // "YYYY-MM-DD"
  final String password;

  const RegisterRequest({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.birthday,
    required this.password,
  });

  Map<String, dynamic> toJson() => {
        'full_name': fullName,
        'email': email,
        'phone': phone,
        'birthday': birthday,
        'password': password,
      };
}

// ── Response wrappers ─────────────────────────────────────────────────────────

class AuthResponse {
  final String accessToken;
  final String? refreshToken;
  final UserModel user;

  const AuthResponse({
    required this.accessToken,
    this.refreshToken,
    required this.user,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      accessToken: json['access_token'] as String,
      refreshToken: json['refresh_token'] as String?,
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
    );
  }
}
