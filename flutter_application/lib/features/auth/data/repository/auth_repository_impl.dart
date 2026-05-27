import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/auth/data/datasource/remote/auth_remote_datasource.dart';
import 'package:flutter_application/features/auth/data/model/auth_session_model.dart';
import 'package:flutter_application/features/auth/data/model/auth_status_model.dart';
import 'package:flutter_application/features/auth/data/model/login_user_model.dart';
import 'package:flutter_application/features/auth/data/model/user_model.dart';
import 'package:flutter_application/features/auth/data/model/verify_otp_model.dart';
import 'package:flutter_application/features/auth/domain/entity/auth_session_entity.dart';
import 'package:flutter_application/features/auth/domain/entity/login_user_entity.dart';
import 'package:flutter_application/features/auth/domain/entity/register_user_entity.dart';
import 'package:flutter_application/features/auth/domain/entity/verify_otp_entity.dart';
import 'package:flutter_application/features/auth/domain/repository/auth_repository.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../../core/error/exceptions.dart';
import '../datasource/local/auth_local_datasource.dart';
import '../model/register_user_model.dart';

class AuthRepositoryImpl extends AuthRepository {
  final AuthRemoteDatasource authRemoteDatasource;
  final AuthLocalDatasource authLocalDatasource;

  AuthRepositoryImpl({
    required this.authRemoteDatasource,
    required this.authLocalDatasource,
  });

  @override
  Future<Either<Failure, AuthSessionModel>> googleRegister() async {
    try {
      final authSession = await authRemoteDatasource.googleRegister();
      await authLocalDatasource.saveTokenData(authSession);
      return Right(authSession);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on GoogleSignInException catch (e) {
      return Left(ServerFailure(e.description ?? 'Google sign-in failed'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await authRemoteDatasource.logout();
      await authLocalDatasource.clearCachedUser();
      return Right(null);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on GoogleSignInException catch (e) {
      return Left(
        ServerFailure(e.description ?? 'Google sign-in logout failed'),
      );
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AuthSessionModel>> googleLogin() async {
    try {
      final authSession = await authRemoteDatasource.googleLogin();
      await authLocalDatasource.saveTokenData(authSession);
      return Right(authSession);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on GoogleSignInException catch (e) {
      return Left(ServerFailure(e.description ?? 'Google sign-in failed'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserModel>> getCurrentUser() async {
    try {
      final user = await authRemoteDatasource.getCurrentUser();
      authLocalDatasource.saveUser(user);
      return Right(user);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AuthStatusModel>> getAuthStatus() async {
    try {
      final isAuthenticated = await authLocalDatasource.isAuthenticated();
      if (!isAuthenticated) {
        return const Right(
          AuthStatusModel(isAuthenticated: false, hasUserData: false),
        );
      }

      final userResponse = await authRemoteDatasource.getCurrentUser();
      authLocalDatasource.saveUser(userResponse);

      return Right(
        AuthStatusModel(
          isAuthenticated: true,
          hasUserData: userResponse.userDetails != null,
        ),
      );
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on NotFoundException catch (e) {
      await authLocalDatasource.clearCachedUser();
      return Left(UnauthorizedFailure(e.message));
    } on NetworkException {
      final cachedUser = authLocalDatasource.getCachedUser();
      return Right(
        AuthStatusModel(
          isAuthenticated: true,
          hasUserData: cachedUser?.hasUserDetails ?? false,
        ),
      );
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> register(RegisterUserEntity request) async {
    try {
      final model = RegisterModel.fromEntity(request);
      await authRemoteDatasource.register(model);
      return Right(null);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on GoogleSignInException catch (e) {
      return Left(ServerFailure(e.description ?? 'Google sign-in failed'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AuthSessionEntity>> login(
    LoginUserEntity request,
  ) async {
    try {
      final model = LoginUserModel.fromEntity(request);
      final authSession = await authRemoteDatasource.login(model);
      await authLocalDatasource.saveTokenData(authSession);
      return Right(authSession);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on GoogleSignInException catch (e) {
      return Left(ServerFailure(e.description ?? 'Google sign-in failed'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> sendOtp(String email) async {
    try {
      final response = await authRemoteDatasource.sendOtp(email);
      return Right(response);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on GoogleSignInException catch (e) {
      return Left(ServerFailure(e.description ?? 'Google sign-in failed'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> verifyOtp(VerifyOtpEntity request) async {
    try {
      final model = VerifyOtpModel.fromEntity(request);
      await authRemoteDatasource.verifyOtp(model);
      return Right(null);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on GoogleSignInException catch (e) {
      return Left(ServerFailure(e.description ?? 'Google sign-in failed'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
