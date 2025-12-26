import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/exceptions.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/personalization/data/datasources/personalization_local_datasource.dart';
import 'package:flutter_application/features/personalization/data/datasources/personalization_remote_datasource.dart';
import 'package:flutter_application/features/personalization/data/model/create_account_request_model.dart';
import 'package:flutter_application/features/personalization/domain/entities/create_account_request_entity.dart';
import 'package:flutter_application/features/personalization/domain/repositories/personalization_repository.dart';

import '../../../auth/data/model/auth_response_model.dart';
import '../../../auth/data/model/user_data_model.dart';
import '../../../auth/domain/entities/auth_response_entity.dart';

class PersonalizationRepositoryImpl implements PersonalizationRepository {
  final PersonalizationRemoteDatasource personalizationRemoteDatasource;
  final PersonalizationLocalDatasource personalizationLocalDatasource;

  PersonalizationRepositoryImpl({
    required this.personalizationRemoteDatasource,
    required this.personalizationLocalDatasource,
  });

  @override
  Future<Either<Failure, AuthResponseEntity>> googleRegister() async {
    try {
      final model = await personalizationRemoteDatasource.googleRegister();
      log('SAVING TOKEN: ${model.token}');
      await personalizationLocalDatasource.saveData(model);
      final verify = await personalizationLocalDatasource.getData();
      log('TOKEN VERIFIED AFTER SAVE: ${verify?.token}');

      if (verify?.token == null) {
        return Left(CacheFailure('Failed to save authentication token'));
      }

      return Right(model.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<void> saveToken(AuthResponseEntity authResponse) async {
    await personalizationLocalDatasource.saveData(
      AuthResponseModel(
        token: authResponse.token,
        user: UserDataModel.fromEntity(authResponse.user),
      ),
    );
  }

  @override
  Future<Either<Failure, void>> createAccount(
    CreateAccountRequestEntity request,
  ) async {
    try {
      final model = CreateAccountRequestModel.fromEntity(request);
      await personalizationRemoteDatasource.createAccount(model);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: ${e.toString()}'));
    }
  }
}
