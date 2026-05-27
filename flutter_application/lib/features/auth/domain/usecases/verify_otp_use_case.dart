import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/auth/domain/entity/verify_otp_entity.dart';
import 'package:flutter_application/features/auth/domain/repository/auth_repository.dart';

class VerifyOtpUseCase extends UseCase<void, VerifyOtpEntity> {
  final AuthRepository _authRepository;

  VerifyOtpUseCase(this._authRepository);

  @override
  Future<Either<Failure, void>> call({required VerifyOtpEntity params}) {
    return _authRepository.verifyOtp(params);
  }
}
