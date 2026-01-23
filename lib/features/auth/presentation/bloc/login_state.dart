part of 'login_bloc.dart';

class LoginState extends Equatable {
  final bool isPasswordVisible;
  final bool rememberMe;

  const LoginState({
    required this.isPasswordVisible,
    required this.rememberMe,
  });

  const LoginState.initial()
      : isPasswordVisible = false,
        rememberMe = false;

  LoginState copyWith({
    bool? isPasswordVisible,
    bool? rememberMe,
  }) {
    return LoginState(
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      rememberMe: rememberMe ?? this.rememberMe,
    );
  }

  @override
  List<Object?> get props => [isPasswordVisible, rememberMe];
}
