import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/auth/domain/repository/auth_repository.dart';

class RegisterUseCase extends UseCase<void, void> {
  final AuthRepository _authRepository;

  RegisterUseCase(this._authRepository);

  @override
  Future<Either<Failure, void>> call({required void params}) {
    return _authRepository.register();
  }
}
