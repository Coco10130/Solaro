import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';

import '../repository/auth_repository.dart';

class LogoutUseCase extends UseCase<void, void> {
  final AuthRepository authRepository;

  LogoutUseCase(this.authRepository);
  
  @override
  Future<Either<Failure, void>> call({void params}) {
    return authRepository.logout();
  }
}
