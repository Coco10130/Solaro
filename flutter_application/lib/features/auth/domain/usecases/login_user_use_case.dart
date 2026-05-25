import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/auth/domain/entity/login_user_entity.dart';
import 'package:flutter_application/features/auth/domain/repository/auth_repository.dart';

import '../entity/auth_session_entity.dart';

class LoginUserUseCase extends UseCase<AuthSessionEntity, LoginUserEntity> {
  final AuthRepository _authRepository;

  LoginUserUseCase(this._authRepository);

  @override
  Future<Either<Failure, AuthSessionEntity>> call({
    required LoginUserEntity params,
  }) {
    return _authRepository.login(params);
  }
}
