part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  const factory AuthEvent.sessionCheckRequested() = AuthSessionCheckRequested;
  const factory AuthEvent.loginRequested({
    required String username,
    required String password,
    required bool rememberMe,
  }) = AuthLoginRequested;
  const factory AuthEvent.registerRequested({
    required String username,
    required String fullName,
    required String password,
    required DateTime dateOfBirth,
    String? avatarPath,
  }) = AuthRegisterRequested;
  const factory AuthEvent.logoutRequested() = AuthLogoutRequested;
  const factory AuthEvent.profileUpdated({
    required String userId,
    required String username,
    required String fullName,
    required DateTime dateOfBirth,
    String? avatarPath,
  }) = AuthProfileUpdated;

  @override
  List<Object?> get props => [];
}

class AuthSessionCheckRequested extends AuthEvent {
  const AuthSessionCheckRequested();
}

class AuthLoginRequested extends AuthEvent {
  final String username;
  final String password;
  final bool rememberMe;

  const AuthLoginRequested({
    required this.username,
    required this.password,
    required this.rememberMe,
  });

  @override
  List<Object?> get props => [username, password, rememberMe];
}

class AuthRegisterRequested extends AuthEvent {
  final String username;
  final String fullName;
  final String password;
  final DateTime dateOfBirth;
  final String? avatarPath;

  const AuthRegisterRequested({
    required this.username,
    required this.fullName,
    required this.password,
    required this.dateOfBirth,
    this.avatarPath,
  });

  @override
  List<Object?> get props => [username, fullName, password, dateOfBirth, avatarPath];
}

class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}

class AuthProfileUpdated extends AuthEvent {
  final String userId;
  final String username;
  final String fullName;
  final DateTime dateOfBirth;
  final String? avatarPath;

  const AuthProfileUpdated({
    required this.userId,
    required this.username,
    required this.fullName,
    required this.dateOfBirth,
    this.avatarPath,
  });

  @override
  List<Object?> get props => [userId, username, fullName, dateOfBirth, avatarPath];
}
