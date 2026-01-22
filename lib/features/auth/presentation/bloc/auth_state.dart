part of 'auth_bloc.dart';

enum AuthStatus { initial, loading, authenticated, unauthenticated, failure }

class AuthState extends Equatable {
  final AuthStatus status;
  final AuthUser? user;
  final String? errorMessage;
  final DateTime? lockUntil;

  const AuthState({
    required this.status,
    required this.user,
    this.errorMessage,
    this.lockUntil,
  });

  const AuthState.initial()
      : status = AuthStatus.initial,
        user = null,
        errorMessage = null,
        lockUntil = null;

  AuthState copyWith({
    AuthStatus? status,
    AuthUser? user,
    String? errorMessage,
    DateTime? lockUntil,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user,
      errorMessage: errorMessage,
      lockUntil: lockUntil,
    );
  }

  @override
  List<Object?> get props => [status, user, errorMessage, lockUntil];
}
