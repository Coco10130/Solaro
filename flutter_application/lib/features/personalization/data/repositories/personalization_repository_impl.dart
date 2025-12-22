import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/exceptions.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/personalization/data/datasources/personalization_local_datasource.dart';
import 'package:flutter_application/features/personalization/data/datasources/personalization_remote_datasource.dart';
import 'package:flutter_application/features/personalization/data/model/create_account_request_model.dart';
import 'package:flutter_application/features/personalization/domain/entities/create_account_request_entity.dart';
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
      return Left(ServerFailure(e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<void> saveToken(TokenEntity token) async {
    await personalizationLocalDatasource.saveData(
      TokenModel(token: token.token),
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
