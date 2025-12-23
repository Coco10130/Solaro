import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/exceptions.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/personalization/data/datasources/places_remote_datasource.dart';
import 'package:flutter_application/features/personalization/domain/entities/mapbox_places_entity.dart';
import 'package:flutter_application/features/personalization/domain/repositories/places_repository.dart';

class PlacesRepositoryImpl implements PlacesRepository {
  final PlacesRemoteDatasource placesRemoteDatasource;

  PlacesRepositoryImpl({required this.placesRemoteDatasource});

  @override
  Future<Either<Failure, List<MapboxPlacesEntity>>> searchPlaces({
    required String query,
  }) async {
    try {
      final places = await placesRemoteDatasource.searchPlaces(query);

      return Right(places.map((e) => e.toEntity()).toList());
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  // @override
  // Future<Either<Failure, List<MapboxPlacesEntity>>> searchPlaces({
  //   required String query,
  //   required String sessionToken,
  //   required String mapboxToken,
  //   String? country,
  //   int? limit,
  // }) async {
  //   try {
  //     final places = await placesRemoteDatasource.searchPlaces(
  //       query,
  //       sessionToken,
  //       mapboxToken,
  //       country,
  //       limit,
  //     );
  //     final entities = places.map((place) => place.toEntity()).toList();
  //     return Right(entities);
  //   } on NetworkException catch (e) {
  //     return Left(NetworkFailure(e.message));
  //   } on ServerException catch (e) {
  //     return Left(ServerFailure(e.message));
  //   } catch (e) {
  //     return Left(ServerFailure(e.toString()));
  //   }
  // }

  // @override
  // Future<Either<Failure, MapboxPlacesEntity>> retrievePlaces({
  //   required String mapboxId,
  //   required String sessionToken,
  //   required String mapboxToken,
  // }) async {
  //   try {
  //     final places = await placesRemoteDatasource.retrievePlaces(
  //       mapboxId,
  //       mapboxToken,
  //       sessionToken,
  //     );
  //     return Right(places.toEntity());
  //   } on NetworkException catch (e) {
  //     return Left(NetworkFailure(e.message));
  //   } on ServerException catch (e) {
  //     return Left(ServerFailure(e.message));
  //   } catch (e) {
  //     return Left(ServerFailure(e.toString()));
  //   }
  // }
}
