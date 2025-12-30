import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/personalization/data/datasource/remote/personalization_remote_datasource.dart';
import 'package:flutter_application/features/personalization/data/model/personalization_model.dart';
import 'package:flutter_application/features/personalization/domain/entity/personalization_entity.dart';
import 'package:flutter_application/features/personalization/domain/repository/personalization_repository.dart';

import '../../../../core/error/exceptions.dart';

class PersonalizationRepositoryImpl implements PersonalizationRepository {
  final PersonalizationRemoteDatasource personalizationRemoteDatasource;

  PersonalizationRepositoryImpl({
    required this.personalizationRemoteDatasource,
  });

  @override
  Future<Either<Failure, void>> createUserProfile(
    PersonalizationEntity request,
  ) async {
    try {
      final model = PersonalizationModel.fromEntity(request);
      final response = personalizationRemoteDatasource.createUserProfile(model);
      return Right(response);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
