import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_application/features/shared/domain/entities/auth_response_entity.dart';

class AuthRegisterUseCases {
  final AuthRepository authRepository;

  AuthRegisterUseCases({required this.authRepository});

  Future<Either<Failure, AuthResponseEntity>> googleRegister() {
    return authRepository.googleRegister();
  }
}
