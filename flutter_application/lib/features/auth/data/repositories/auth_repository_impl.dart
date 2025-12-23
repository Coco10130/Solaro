import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/exceptions.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:flutter_application/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:flutter_application/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_application/features/shared/data/model/auth_response_model.dart';
import 'package:flutter_application/features/shared/data/model/user_data_model.dart';
import 'package:flutter_application/features/shared/domain/entities/auth_response_entity.dart';
import 'package:flutter_application/features/shared/domain/entities/user_entities.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource authRemoteDatasource;
  final AuthLocalDatasource authLocalDatasource;

  AuthRepositoryImpl({
    required this.authRemoteDatasource,
    required this.authLocalDatasource,
  });

  @override
  Future<Either<Failure, AuthResponseEntity>> googleLogin() async {
    try {
      final model = await authRemoteDatasource.googleLogin();
      final entity = model.toEntity();
      await authLocalDatasource.saveData(model);
      return Right(entity);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      log('Error on AuthRepoImpl Catch: ${e.toString()}');
      return Left(ServerFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, AuthResponseEntity>> googleRegister() async {
    try {
      final model = await authRemoteDatasource.googleRegister();
      final entity = model.toEntity();
      await authLocalDatasource.saveData(model);
      return Right(entity);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      log('Error on AuthRepoImpl Catch: ${e.toString()}');
      return Left(ServerFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<void> saveToken(AuthResponseEntity authResponse) async {
    try {
      await authLocalDatasource.saveData(
        AuthResponseModel(
          token: authResponse.token,
          user: UserDataModel.fromEntity(authResponse.user),
        ),
      );
    } catch (e) {
      throw CacheException('Failed to save token');
    }
  }

  @override
  Future<UserEntities?> getCachedUser() async {
    try {
      final authResponse = await authLocalDatasource.getData();
      if (authResponse == null) return null;

      return authResponse.toEntity().user;
    } catch (e) {
      log('Failed to get cached user: $e');
      return null;
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await authRemoteDatasource.logout();
      await authLocalDatasource.clear();
      return Right(null);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      throw Left(CacheException('Failed to logout user'));
    }
  }
}
