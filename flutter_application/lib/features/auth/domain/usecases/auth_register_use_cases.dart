import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/auth/domain/entities/token_entity.dart';
import 'package:flutter_application/features/auth/domain/repositories/auth_repository.dart';

class AuthRegisterUseCases {
  final AuthRepository authRepository;

  AuthRegisterUseCases({required this.authRepository});

  Future<Either<Failure, TokenEntity>> googleRegister() {
    return authRepository.googleRegister();
  }
}
