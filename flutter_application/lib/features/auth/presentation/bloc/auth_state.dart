import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/shared/domain/entities/token_entity.dart';

enum AuthStatus { initial, loading, success, error }

class AuthState extends Equatable {
  final AuthStatus status;
  final TokenEntity? token;
  final String? errorMessage;

  const AuthState._({required this.status, this.token, this.errorMessage});

  factory AuthState.initial() => const AuthState._(status: AuthStatus.initial);

  AuthState copyWith({
    AuthStatus? status,
    TokenEntity? token,
    String? errorMessage,
  }) {
    return AuthState._(
      status: status ?? this.status,
      token: token ?? this.token,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, token, errorMessage];
}
