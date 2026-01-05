import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/exceptions.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/personalization/data/datasources/places_remote_datasource.dart';
import 'package:flutter_application/features/personalization/domain/repositories/places_repository.dart';

import '../model/places_model.dart';

class PlacesRepositoryImpl implements PlacesRepository {
  final PlacesRemoteDatasource placesRemoteDatasource;

  PlacesRepositoryImpl({required this.placesRemoteDatasource});

  @override
  Future<Either<Failure, List<PlacesModel>>> searchPlaces({
    required String query,
  }) async {
    try {
      final places = await placesRemoteDatasource.searchPlaces(query);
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
