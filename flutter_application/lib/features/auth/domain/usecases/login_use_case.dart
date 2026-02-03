import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';

import '../entity/auth_session_entity.dart';
import '../repository/auth_repository.dart';

class LoginUseCase extends UseCase<AuthSessionEntity, void> {
  final AuthRepository authRepository;

  LoginUseCase(this.authRepository);

  @override
  Future<Either<Failure, AuthSessionEntity>> call({void params}) {
    return authRepository.googleLogin();
  }
}
