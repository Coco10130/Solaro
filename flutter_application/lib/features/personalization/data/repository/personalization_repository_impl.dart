import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/personalization/data/model/user_details_model.dart';
import 'package:flutter_application/features/personalization/domain/entity/user_details_entity.dart';
import 'package:flutter_application/features/personalization/domain/repository/personalization_repository.dart';

import '../../../../core/error/exceptions.dart';
import '../datasource/remote/personalization_remote_datasource.dart';

class PersonalizationRepositoryImpl implements PersonalizationRepository {
  final PersonalizationRemoteDatasource personalizationRemoteDatasource;

  PersonalizationRepositoryImpl({
    required this.personalizationRemoteDatasource,
  });

  @override
  Future<Either<Failure, void>> createUserDetails(
    UserDetailsEntity request,
  ) async {
    try {
      final model = UserDetailsModel.fromEntity(request);
      final data = await personalizationRemoteDatasource.createUserDetails(
        model,
      );
      return Right(data);
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
