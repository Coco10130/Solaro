import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/exceptions.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:flutter_application/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:flutter_application/features/auth/data/models/token_model.dart';
import 'package:flutter_application/features/auth/domain/entities/token_entity.dart';
import 'package:flutter_application/features/auth/domain/repositories/auth_repository.dart';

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
    } on ServerException catch (e) {
      log('Error on AuthRepoImpl Server: ${e.toString()}');
      return Left(ServerFailure(e.message, statusCode: e.statusCode));
    } on CacheException catch (e) {
      log('Error on AuthRepoImpl Cache: ${e.toString()}');
      return Left(CacheFailure(e.message));
    } catch (e) {
      log('Error on AuthRepoImpl Catch: ${e.toString()}');
      return Left(ServerFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<void> saveToken(TokenEntity token) async {
    await authLocalDatasource.saveData(TokenModel(token: token.token));
  }
}
