abstract class LoginUserEvent {}

class LoginUser extends LoginUserEvent {}

class LoginUserEmailChanged extends LoginUserEvent {
  final String email;

  LoginUserEmailChanged({required this.email});
}

class LoginUserPasswordChanged extends LoginUserEvent {
  final String password;

  LoginUserPasswordChanged({required this.password});
}
