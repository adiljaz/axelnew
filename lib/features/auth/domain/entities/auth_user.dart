import 'package:equatable/equatable.dart';

class AuthUser extends Equatable {
  final String id;
  final String username;
  final String fullName;
  final String password;
  final DateTime dateOfBirth;
  final String? avatarPath;

  const AuthUser({
    required this.id,
    required this.username,
    required this.fullName,
    required this.password,
    required this.dateOfBirth,
    this.avatarPath,
  });

  AuthUser copyWith({
    String? username,
    String? fullName,
    String? password,
    DateTime? dateOfBirth,
    String? avatarPath,
  }) {
    return AuthUser(
      id: id,
      username: username ?? this.username,
      fullName: fullName ?? this.fullName,
      password: password ?? this.password,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      avatarPath: avatarPath ?? this.avatarPath,
    );
  }

  @override
  List<Object?> get props => [id, username, fullName, password, dateOfBirth, avatarPath];
}
