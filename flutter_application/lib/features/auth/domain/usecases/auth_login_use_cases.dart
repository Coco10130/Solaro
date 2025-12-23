import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_application/features/shared/domain/entities/auth_response_entity.dart';

class AuthLoginUseCases {
  final AuthRepository authRepository;

  AuthLoginUseCases({required this.authRepository});

  Future<Either<Failure, AuthResponseEntity>> googleLogin() {
    return authRepository.googleLogin();
  }
}
