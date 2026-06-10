import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/auth/domain/entity/auth_status_entity.dart';
import 'package:flutter_application/features/auth/domain/repository/auth_repository.dart';

class GetAuthStatusUseCase extends UseCase<AuthStatusEntity, void> {
  final AuthRepository _authRepository;

  GetAuthStatusUseCase(this._authRepository);

  @override
  Future<Either<Failure, AuthStatusEntity>> call({void params}) {
    return _authRepository.getAuthStatus();
  }
}
