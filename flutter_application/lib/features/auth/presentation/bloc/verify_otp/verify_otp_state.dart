import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/auth/domain/entity/verify_otp_entity.dart';

enum VerifyOtpStateStatus { initial, loading, success, failure }

class VerifyOtpState extends Equatable {
  final VerifyOtpStateStatus? status;
  final String? errorMessage;
  final VerifyOtpEntity? entity;

  const VerifyOtpState({required this.status, this.errorMessage, this.entity});

  VerifyOtpState copyWith({
    VerifyOtpStateStatus? status,
    String? errorMessage,
    VerifyOtpEntity? entity,
  }) {
    return VerifyOtpState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      entity: entity ?? this.entity,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, entity];
}
