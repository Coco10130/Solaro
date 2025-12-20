import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/exceptions.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:flutter_application/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:flutter_application/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_application/features/shared/data/model/token_model.dart';
import 'package:flutter_application/features/shared/domain/entities/token_entity.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource authRemoteDatasource;
  final AuthLocalDatasource authLocalDatasource;

  AuthRepositoryImpl({
    required this.authRemoteDatasource,
    required this.authLocalDatasource,
  });

  @override
  Future<Either<Failure, TokenEntity>> googleLogin() async {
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
  Future<Either<Failure, TokenEntity>> googleRegister() async {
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
  Future<void> saveToken(TokenEntity token) async {
    try {
      await authLocalDatasource.saveData(TokenModel(token: token.token));
    } catch (e) {
      throw CacheException('Failed to save token');
    }
  }
}
