import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/auth/domain/repository/auth_repository.dart';

class SendOtpUseCase extends UseCase<String, String> {
  final AuthRepository _authRepository;

  SendOtpUseCase(this._authRepository);

  @override
  Future<Either<Failure, String>> call({required String params}) {
    return _authRepository.sendOtp(params);
  }
}
