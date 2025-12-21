import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_application/features/shared/domain/entities/token_entity.dart';

class AuthRegisterUseCases {
  final AuthRepository authRepository;

  AuthRegisterUseCases({required this.authRepository});

  Future<Either<Failure, TokenEntity>> googleRegister() {
    return authRepository.googleRegister();
  }
}
