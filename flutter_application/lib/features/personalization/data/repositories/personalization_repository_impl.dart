import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/exceptions.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/personalization/data/datasources/personalization_local_datasource.dart';
import 'package:flutter_application/features/personalization/data/datasources/personalization_remote_datasource.dart';
import 'package:flutter_application/features/personalization/domain/repositories/personalization_repository.dart';
import 'package:flutter_application/features/shared/data/model/token_model.dart';
import 'package:flutter_application/features/shared/domain/entities/token_entity.dart';

class PersonalizationRepositoryImpl implements PersonalizationRepository {
  final PersonalizationRemoteDatasource personalizationRemoteDatasource;
  final PersonalizationLocalDatasource personalizationLocalDatasource;

  PersonalizationRepositoryImpl({
    required this.personalizationRemoteDatasource,
    required this.personalizationLocalDatasource,
  });

  @override
  Future<Either<Failure, TokenEntity>> googleRegister() async {
    try {
      final model = await personalizationRemoteDatasource.googleRegister();
      final entity = model.toEntity();
      await personalizationLocalDatasource.saveData(model);
      return Right(entity);
    } on ServerException catch (e) {
      log('Error on PersonalizationRepoImpl Server: ${e.toString()}');
      return Left(ServerFailure(e.message));
    } on CacheException catch (e) {
      log('Error on PersonalizationRepoImpl Cache: ${e.toString()}');
      return Left(CacheFailure(e.message));
    } catch (e) {
      log('Error on PersonalizationRepoImpl Catch: ${e.toString()}');
      return Left(ServerFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<void> saveToken(TokenEntity token) async {
    await personalizationLocalDatasource.saveData(
      TokenModel(token: token.token),
    );
  }
}
