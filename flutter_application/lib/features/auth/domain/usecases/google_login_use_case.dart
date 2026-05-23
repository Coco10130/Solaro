import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';

import '../entity/auth_session_entity.dart';
import '../repository/auth_repository.dart';

class GoogleLoginUseCase extends UseCase<AuthSessionEntity, void> {
  final AuthRepository authRepository;

  GoogleLoginUseCase(this.authRepository);

  @override
  Future<Either<Failure, AuthSessionEntity>> call({void params}) {
    return authRepository.googleLogin();
  }
}
