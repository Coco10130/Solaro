import 'package:equatable/equatable.dart';

const _keep = Object();

enum RegisterUserStateStatus { initial, loading, success, failure }

class RegisterUserState extends Equatable {
  final RegisterUserStateStatus status;
  final String? errorMessage;
  final String? fullName;
  final String? email;
  final String? password;
  final String? confirmPassword;

  final String? fullNameError;
  final String? emailError;
  final String? passwordError;
  final String? confirmPasswordError;

  final bool isTermsAccepted;

  bool get isSubmitDisabled =>
      !isTermsAccepted ||
      fullNameError != null ||
      emailError != null ||
      passwordError != null ||
      confirmPasswordError != null;

  const RegisterUserState({
    this.status = RegisterUserStateStatus.initial,
    this.errorMessage,
    this.fullName,
    this.email,
    this.password,
    this.confirmPassword,

    this.fullNameError,
    this.emailError,
    this.passwordError,
    this.confirmPasswordError,

    this.isTermsAccepted = false,
  });

  RegisterUserState copyWith({
    RegisterUserStateStatus? status,
    String? errorMessage,
    String? fullName,
    String? email,
    String? password,
    String? confirmPassword,

    Object? fullNameError = _keep,
    Object? emailError = _keep,
    Object? passwordError = _keep,
    Object? confirmPasswordError = _keep,

    bool? isTermsAccepted,
  }) {
    return RegisterUserState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,

      fullNameError: fullNameError == _keep
          ? this.fullNameError
          : fullNameError as String?,
      emailError: emailError == _keep ? this.emailError : emailError as String?,
      passwordError: passwordError == _keep
          ? this.passwordError
          : passwordError as String?,
      confirmPasswordError: confirmPasswordError == _keep
          ? this.confirmPasswordError
          : confirmPasswordError as String?,

      isTermsAccepted: isTermsAccepted ?? this.isTermsAccepted,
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

    fullNameError,
    emailError,
    passwordError,
    confirmPasswordError,

    isTermsAccepted,
  ];
}
