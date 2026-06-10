import 'package:equatable/equatable.dart';

enum SendOtpStateStatus { initial, loading, success, failure }

class SendOtpState extends Equatable {
  final SendOtpStateStatus? status;
  final String? errorMessage;
  final String? hash;
  final String? email;

  const SendOtpState({
    required this.status,
    this.errorMessage,
    this.hash,
    this.email,
  });

  SendOtpState copyWith({
    SendOtpStateStatus? status,
    String? errorMessage,
    String? email,
    String? hash,
  }) {
    return SendOtpState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      hash: hash ?? this.hash,
      email: email ?? this.email,
    );
  }

  @override
  List<Object?> get props => [
    status,
    errorMessage,
    hash,
    email,
  ];
}
