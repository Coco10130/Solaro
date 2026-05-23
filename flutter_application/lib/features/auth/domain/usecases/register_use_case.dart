import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/auth/domain/repository/auth_repository.dart';

import '../entity/register_user_entity.dart';

class RegisterUseCase extends UseCase<void, RegisterUserEntity> {
  final AuthRepository _authRepository;

  RegisterUseCase(this._authRepository);

  @override
  Future<Either<Failure, void>> call({required RegisterUserEntity params}) {
    return _authRepository.register(params);
  }
}
