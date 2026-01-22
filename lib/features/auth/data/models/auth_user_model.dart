import 'package:forinterview/features/auth/domain/entities/auth_user.dart';

class AuthUserModel extends AuthUser {
  const AuthUserModel({
    required super.id,
    required super.username,
    required super.fullName,
    required super.password,
    required super.dateOfBirth,
    super.avatarPath,
  });

  factory AuthUserModel.fromMap(Map<String, dynamic> map) {
    return AuthUserModel(
      id: map['id'] as String,
      username: map['username'] as String,
      fullName: map['full_name'] as String,
      password: map['password'] as String,
      dateOfBirth: DateTime.parse(map['dob'] as String),
      avatarPath: map['avatar_path'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'full_name': fullName,
      'password': password,
      'dob': dateOfBirth.toIso8601String(),
      'avatar_path': avatarPath,
    };
  }

  @override
  AuthUserModel copyWith({
    String? id,
    String? username,
    String? fullName,
    String? password,
    DateTime? dateOfBirth,
    String? avatarPath,
  }) {
    return AuthUserModel(
      id: id ?? this.id,
      username: username ?? this.username,
      fullName: fullName ?? this.fullName,
      password: password ?? this.password,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      avatarPath: avatarPath ?? this.avatarPath,
    );
  }
}
