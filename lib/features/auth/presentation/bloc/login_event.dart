part of 'login_bloc.dart';

abstract class LoginEvent extends Equatable {
  const LoginEvent();

  @override
  List<Object?> get props => [];
}

class LoginPasswordVisibilityToggled extends LoginEvent {
  const LoginPasswordVisibilityToggled();
}

class LoginRememberMeToggled extends LoginEvent {
  final bool rememberMe;

  const LoginRememberMeToggled(this.rememberMe);

  @override
  List<Object?> get props => [rememberMe];
}
