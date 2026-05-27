import 'package:equatable/equatable.dart';

import '../../../domain/entity/auth_session_entity.dart';

const _keep = Object();

enum LoginUserStateStatus { initial, loading, success, failure }

class LoginUserState extends Equatable {
  final LoginUserStateStatus? status;
  final String? errorMessage;
  final AuthSessionEntity? token;

  final bool hasUserDetails;

  final String? email;
  final String? password;

  final String? emailError;
  final String? passwordError;

  bool get isSubmitDisabled => emailError != null || passwordError != null;

  const LoginUserState({
    this.status = LoginUserStateStatus.initial,
    this.errorMessage,
    this.token,

    this.hasUserDetails = false,

    this.email,
    this.password,

    this.emailError,
    this.passwordError,
  });

  LoginUserState copyWith({
    LoginUserStateStatus? status,
    String? errorMessage,
    AuthSessionEntity? token,

    bool? hasUserDetails,

    String? email,
    String? password,

    Object? emailError = _keep,
    Object? passwordError = _keep,
  }) {
    return LoginUserState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      token: token ?? this.token,

      hasUserDetails: hasUserDetails ?? this.hasUserDetails,

      email: email ?? this.email,
      password: password ?? this.password,

      emailError: emailError == _keep ? this.emailError : emailError as String?,
      passwordError: passwordError == _keep
          ? this.passwordError
          : passwordError as String?,
    );
  }

  @override
  List<Object?> get props => [
    status,
    errorMessage,
    token,
    hasUserDetails,
    email,
    password,
    emailError,
    passwordError,
  ];
}
