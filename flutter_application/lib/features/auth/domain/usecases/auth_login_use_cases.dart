import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/auth/domain/entities/token_entity.dart';
import 'package:flutter_application/features/auth/domain/repositories/auth_repository.dart';

class AuthLoginUseCases {
  final AuthRepository authRepository;

  AuthLoginUseCases({required this.authRepository});

  Future<Either<Failure, TokenEntity>> googleLogin() {
    return authRepository.googleLogin();
  }
}
