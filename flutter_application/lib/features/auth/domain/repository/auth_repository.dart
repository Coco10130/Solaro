import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/auth/domain/entity/auth_session_entity.dart';
import 'package:flutter_application/features/auth/domain/entity/auth_status_entity.dart';
import 'package:flutter_application/features/auth/domain/entity/login_user_entity.dart';
import 'package:flutter_application/features/auth/domain/entity/user_entity.dart';
import 'package:flutter_application/features/auth/domain/entity/verify_otp_entity.dart';

import '../entity/register_user_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, AuthSessionEntity>> googleRegister();
  Future<Either<Failure, AuthSessionEntity>> googleLogin();

  Future<Either<Failure, AuthSessionEntity>> appleRegister();

  Future<Either<Failure, void>> register(RegisterUserEntity registerUserEntity);
  Future<Either<Failure, AuthSessionEntity>> login(
    LoginUserEntity loginUserEntity,
  );
  Future<Either<Failure, void>> logout();

  Future<Either<Failure, UserEntity>> getCurrentUser();
  Future<Either<Failure, AuthStatusEntity>> getAuthStatus();

  Future<Either<Failure, String>> sendOtp(String email);
  Future<Either<Failure, void>> verifyOtp(VerifyOtpEntity verifyOtpEntity);
}
