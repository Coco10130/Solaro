import 'package:dartz/dartz.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failure.dart';
import '../../domain/entity/auth_session_entity.dart';
import '../../domain/entity/login_user_entity.dart';
import '../../domain/entity/register_user_entity.dart';
import '../../domain/entity/verify_otp_entity.dart';
import '../../domain/repository/auth_repository.dart';
import '../datasource/local/auth_local_datasource.dart';
import '../datasource/remote/auth_remote_datasource.dart';
import '../model/auth_session_model.dart';
import '../model/auth_status_model.dart';
import '../model/login_user_model.dart';
import '../model/register_user_model.dart';
import '../model/user_model.dart';
import '../model/verify_otp_model.dart';

class AuthRepositoryImpl extends AuthRepository {
  final AuthRemoteDatasource authRemoteDatasource;
  final AuthLocalDatasource authLocalDatasource;

  AuthRepositoryImpl({
    required this.authRemoteDatasource,
    required this.authLocalDatasource,
  });

  // Single error handler for all methods
  Future<Either<Failure, T>> _execute<T>(Future<T> Function() action) async {
    try {
      return Right(await action());
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on GoogleSignInException catch (e) {
      return Left(ServerFailure(e.description ?? 'Sign-in failed'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AuthSessionModel>> googleRegister() =>
      _execute(() async {
        final session = await authRemoteDatasource.googleRegister();
        await authLocalDatasource.saveTokenData(session);
        return session;
      });

  @override
  Future<Either<Failure, AuthSessionModel>> googleLogin() => _execute(() async {
    final session = await authRemoteDatasource.googleLogin();
    await authLocalDatasource.saveTokenData(session);
    return session;
  });

  @override
  Future<Either<Failure, AuthSessionModel>> appleRegister() =>
      _execute(() async {
        final session = await authRemoteDatasource.appleRegister();
        await authLocalDatasource.saveTokenData(session);
        return session;
      });

  // FOR APPLE LOGIN

  @override
  Future<Either<Failure, AuthSessionEntity>> login(LoginUserEntity request) =>
      _execute(() async {
        final session = await authRemoteDatasource.login(
          LoginUserModel.fromEntity(request),
        );
        await authLocalDatasource.saveTokenData(session);
        return session;
      });

  @override
  Future<Either<Failure, void>> register(RegisterUserEntity request) =>
      _execute(
        () => authRemoteDatasource.register(RegisterModel.fromEntity(request)),
      );

  @override
  Future<Either<Failure, void>> logout() => _execute(() async {
    await authRemoteDatasource.logout();
    await authLocalDatasource.clearCachedUser();
  });

  @override
  Future<Either<Failure, UserModel>> getCurrentUser() => _execute(() async {
    final user = await authRemoteDatasource.getCurrentUser();
    authLocalDatasource.saveUser(user);
    return user;
  });

  @override
  Future<Either<Failure, String>> sendOtp(String email) =>
      _execute(() => authRemoteDatasource.sendOtp(email));

  @override
  Future<Either<Failure, void>> verifyOtp(VerifyOtpEntity request) => _execute(
    () => authRemoteDatasource.verifyOtp(VerifyOtpModel.fromEntity(request)),
  );

  @override
  Future<Either<Failure, AuthStatusModel>> getAuthStatus() async {
    try {
      final isAuthenticated = await authLocalDatasource.isAuthenticated();
      if (!isAuthenticated) {
        return const Right(
          AuthStatusModel(isAuthenticated: false, hasUserData: false),
        );
      }
      final user = await authRemoteDatasource.getCurrentUser();
      authLocalDatasource.saveUser(user);
      return Right(
        AuthStatusModel(
          isAuthenticated: true,
          hasUserData: user.userDetails != null,
        ),
      );
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on NotFoundException catch (e) {
      await authLocalDatasource.clearCachedUser();
      return Left(UnauthorizedFailure(e.message));
    } on NetworkException {
      final cached = authLocalDatasource.getCachedUser();
      return Right(
        AuthStatusModel(
          isAuthenticated: true,
          hasUserData: cached?.hasUserDetails ?? false,
        ),
      );
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
