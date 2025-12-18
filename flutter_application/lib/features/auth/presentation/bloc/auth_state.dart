import 'package:flutter_application/features/auth/domain/entities/token_entity.dart';

enum AuthStatus { initial, loading, success, error }

class AuthState {
  final AuthStatus status;
  final TokenEntity? token;
  final String? errorMessage;

  AuthState._({required this.status, this.token, this.errorMessage});

  factory AuthState.initial() => AuthState._(status: AuthStatus.initial);

  AuthState copyWith({
    AuthStatus? status,
    TokenEntity? token,
    String? errorMessage,
  }) {
    return AuthState._(
      status: status ?? this.status,
      token: token ?? this.token,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
