import 'package:flutter_application/features/auth/domain/entity/verify_otp_entity.dart';

abstract class VerifyOtpEvent {}

class VerifyOtp extends VerifyOtpEvent {
  final VerifyOtpEntity entity;

  VerifyOtp({required this.entity});
}
