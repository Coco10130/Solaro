import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/auth/domain/entity/auth_session_entity.dart';

enum AuthStateStatus { initial, authenticated, unauthenticated, loading, error }

class AuthState extends Equatable {
  final AuthStateStatus status;
  final String? errorMessage;
  final AuthSessionEntity? token;
  final bool hasUserDetails;

  const AuthState({
    this.status = AuthStateStatus.initial,
    this.errorMessage,
    this.token,
    this.hasUserDetails = false,
  });

  AuthState copyWith({
    AuthStateStatus? status,
    String? errorMessage,
    AuthSessionEntity? token,
    bool? hasUserDetails,
  }) {
    return AuthState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      token: token ?? this.token,
      hasUserDetails: hasUserDetails ?? this.hasUserDetails,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, token, hasUserDetails];
}
