import 'package:equatable/equatable.dart';

enum AuthRedirectStateStatus {
  initial,
  loading,
  toHome,
  toPersonalization,
  toOnboarding,
}

class AuthRedirectState extends Equatable {
  final AuthRedirectStateStatus status;
  final String? errorMessage;

  const AuthRedirectState({
    this.status = AuthRedirectStateStatus.initial,
    this.errorMessage,
  });

  AuthRedirectState copyWith({
    AuthRedirectStateStatus? status,
    String? errorMessage,
  }) {
    return AuthRedirectState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage];
}
