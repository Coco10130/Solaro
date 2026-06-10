import 'package:equatable/equatable.dart';

class VerifyOtpEntity extends Equatable {
  final String? email;
  final String? otp;
  final String? hash;

  const VerifyOtpEntity({
    required this.email,
    required this.otp,
    required this.hash,
  });

  @override
  List<Object?> get props => [email, otp, hash];
}
