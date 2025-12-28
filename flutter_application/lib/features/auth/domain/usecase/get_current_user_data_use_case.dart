import 'package:dartz/dartz.dart';
import 'package:flutter_application/config/di/di_imports.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/auth/domain/entity/user_entity.dart';

class GetCurrentUserDataUseCase extends UseCase<UserEntity, void> {
  final AuthRepository _authRepository;

  GetCurrentUserDataUseCase(this._authRepository);

  @override
  Future<Either<Failure, UserEntity>> call({void params}) {
    return _authRepository.getCurrentUserData();
  }
}
