import 'package:equatable/equatable.dart';

enum CheckoutSessionStateStatus { initial, loading, success, failure }

class CheckoutSessionState extends Equatable {
  final CheckoutSessionStateStatus status;
  final String? clientSecret;
  final String? errorMessage;

  const CheckoutSessionState({
    required this.status,
    this.clientSecret,
    this.errorMessage,
  });

  CheckoutSessionState copyWith({
    CheckoutSessionStateStatus? status,
    String? clientSecret,
    String? errorMessage,
  }) {
    return CheckoutSessionState(
      status: status ?? this.status,
      clientSecret: clientSecret ?? this.clientSecret,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, clientSecret, errorMessage];
}
