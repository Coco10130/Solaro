abstract class RegisterUserEvent {}

class RegisterUser extends RegisterUserEvent {}

class RegisterUserFullNameChanged extends RegisterUserEvent {
  final String fullName;

  RegisterUserFullNameChanged({required this.fullName});
}

class RegisterUserEmailChanged extends RegisterUserEvent {
  final String email;

  RegisterUserEmailChanged({required this.email});
}

class RegisterUserPasswordChanged extends RegisterUserEvent {
  final String password;

  RegisterUserPasswordChanged({required this.password});
}

class RegisterUserConfirmPasswordChanged extends RegisterUserEvent {
  final String confirmPassword;

  RegisterUserConfirmPasswordChanged({required this.confirmPassword});
}

class RegisterUserTermsChanged extends RegisterUserEvent {
  final bool isAccepted;
  RegisterUserTermsChanged({required this.isAccepted});
}
