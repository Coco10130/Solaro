import 'package:flutter_application/features/auth/domain/entity/verify_otp_entity.dart';

class VerifyOtpModel extends VerifyOtpEntity {
  const VerifyOtpModel({
    required super.email,
    required super.otp,
    required super.hash,
  });

  factory VerifyOtpModel.fromEntity(VerifyOtpEntity entity) {
    return VerifyOtpModel(
      email: entity.email,
      otp: entity.otp,
      hash: entity.hash,
    );
  }
}
