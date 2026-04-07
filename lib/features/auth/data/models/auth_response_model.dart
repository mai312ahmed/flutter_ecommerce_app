import 'package:flutter_ecommerce_app/features/auth/data/models/user_model.dart';

class AuthResponseModel {
  final UserModel user;
  final String token;
  final String? refreshToken;
  final DateTime expiresAt;

  const AuthResponseModel({
    required this.user,
    required this.token,
    this.refreshToken,
    required this.expiresAt,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      user: json['user'] != null
          ? UserModel.fromJson(json['user'] as Map<String, dynamic>)
          : UserModel.empty(), 
      token: json['token']?.toString() ?? '',
      refreshToken: json['refreshToken']?.toString(),
      expiresAt: json['expiresAt'] != null
          ? DateTime.tryParse(json['expiresAt'].toString()) ?? DateTime.now()
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': user.toJson(),
      'token': token,
      'refreshToken': refreshToken,
      'expiresAt': expiresAt.toIso8601String(),
    };
  }

  AuthResponseModel copyWith({
    UserModel? user,
    String? token,
    String? refreshToken,
    DateTime? expiresAt,
  }) {
    return AuthResponseModel(
      user: user ?? this.user,
      token: token ?? this.token,
      refreshToken: refreshToken ?? this.refreshToken,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
}
