import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/shared/domain/entities/auth_response_entity.dart';
import 'package:flutter_application/features/shared/domain/entities/user_entities.dart';

abstract class AuthRepository {
  Future<Either<Failure, AuthResponseEntity>> googleLogin();
  Future<Either<Failure, AuthResponseEntity>> googleRegister();
  Future<void> saveToken(AuthResponseEntity token);
  Future<UserEntities?> getCachedUser();
  Future<Either<Failure, void>> logout();
}
