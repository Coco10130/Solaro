import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/auth/domain/entity/auth_session_entity.dart';
import 'package:flutter_application/features/auth/domain/repository/auth_repository.dart';

class LoginUseCase extends UseCase<AuthSessionEntity, void> {
  final AuthRepository _authRepository;

  LoginUseCase(this._authRepository);

  @override
  Future<Either<Failure, AuthSessionEntity>> call({void params}) {
    return _authRepository.googleLogin();
  }
}
