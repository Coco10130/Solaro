import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/personalization/domain/entity/place_entity.dart';
import 'package:flutter_application/features/personalization/domain/repository/place_repository.dart';

import '../../../../core/error/exceptions.dart';
import '../datasource/remote/place_remote_datasource.dart';

class PlaceRepositoryImpl implements PlaceRepository {
  final PlaceRemoteDatasource placeRemoteDatasource;

  PlaceRepositoryImpl({required this.placeRemoteDatasource});

  @override
  Future<Either<Failure, List<PlaceEntity>>> searchPlaces({
    required query,
  }) async {
    try {
      final places = await placeRemoteDatasource.searchPlaces(query);
      return Right(places);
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
