import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/shared/domain/entities/auth_response_entity.dart';

enum AuthStatus { initial, loading, success, error }

class AuthState extends Equatable {
  final AuthStatus status;
  final AuthResponseEntity? authResponse;
  final String? errorMessage;

  const AuthState._({
    required this.status,
    this.authResponse,
    this.errorMessage,
  });

  factory AuthState.initial() => const AuthState._(status: AuthStatus.initial);

  AuthState copyWith({
    AuthStatus? status,
    AuthResponseEntity? token,
    String? errorMessage,
  }) {
    return AuthState._(
      status: status ?? this.status,
      authResponse: authResponse ?? this.authResponse,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, authResponse, errorMessage];
}
