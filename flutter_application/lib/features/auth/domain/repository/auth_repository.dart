import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/auth/domain/entity/auth_session_entity.dart';
import 'package:flutter_application/features/auth/domain/entity/user_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, AuthSessionEntity>> googleRegister();
  Future<Either<Failure, AuthSessionEntity>> googleLogin();
  Future<Either<Failure, UserEntity>> getCurrentUserData();

  Future<Either<Failure, void>> logout();
}
