import 'package:equatable/equatable.dart';

enum RegisterUserStateStatus { initial, loading, success, failure }

class RegisterUserState extends Equatable {
  final RegisterUserStateStatus status;
  final String? errorMessage;
  final String? fullName;
  final String? email;
  final String? password;
  final String? confirmPassword;

  final bool isNameValid;
  final bool isEmailValid;
  final bool isPasswordValid;
  final bool isConfirmPasswordValid;
  final bool isPasswordEqualToConfirmedPassword;

  final String? fullNameError;
  final String? emailError;
  final String? passwordError;
  final String? confirmPasswordError;

  bool get isFormValid =>
      isNameValid &&
      isEmailValid &&
      isPasswordValid &&
      isConfirmPasswordValid &&
      isPasswordEqualToConfirmedPassword;

  const RegisterUserState({
    this.status = RegisterUserStateStatus.initial,
    this.errorMessage,
    this.fullName,
    this.email,
    this.password,
    this.confirmPassword,

    this.isNameValid = false,
    this.isEmailValid = false,
    this.isPasswordValid = false,
    this.isConfirmPasswordValid = false,
    this.isPasswordEqualToConfirmedPassword = false,

    this.fullNameError,
    this.emailError,
    this.passwordError,
    this.confirmPasswordError,
  });

  RegisterUserState copyWith({
    RegisterUserStateStatus? status,
    String? errorMessage,
    String? fullName,
    String? email,
    String? password,
    String? confirmPassword,

    bool? isNameValid,
    bool? isEmailValid,
    bool? isPasswordValid,
    bool? isConfirmPasswordValid,
    bool? isPasswordEqualToConfirmedPassword,

    String? fullNameError,
    String? emailError,
    String? passwordError,
    String? confirmPasswordError,
  }) {
    return RegisterUserState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      isNameValid: isNameValid ?? this.isNameValid,
      isEmailValid: isEmailValid ?? this.isEmailValid,
      isPasswordValid: isPasswordValid ?? this.isPasswordValid,
      isConfirmPasswordValid:
          isConfirmPasswordValid ?? this.isConfirmPasswordValid,
      isPasswordEqualToConfirmedPassword:
          isPasswordEqualToConfirmedPassword ??
          this.isPasswordEqualToConfirmedPassword,

      fullNameError: fullNameError,
      emailError: emailError,
      passwordError: passwordError,
      confirmPasswordError: confirmPasswordError,
    );
  }

  @override
  List<Object?> get props => [
    status,
    errorMessage,
    fullName,
    email,
    password,
    confirmPassword,
    isNameValid,
    isEmailValid,
    isPasswordValid,
    isConfirmPasswordValid,
    isPasswordEqualToConfirmedPassword,

    fullNameError,
    emailError,
    passwordError,
    confirmPasswordError,
  ];
}
