import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/exceptions.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/personalization/data/datasource/search_places_remote_datasource.dart';
import 'package:flutter_application/features/personalization/domain/entities/mapbox_places_entity.dart';
import 'package:flutter_application/features/personalization/domain/repositories/search_places_repository.dart';

class SearchPlacesRepositoryImpl implements SearchPlacesRepository {
  final SearchPlacesRemoteDatasource searchPlacesRemoteDatasource;

  SearchPlacesRepositoryImpl({required this.searchPlacesRemoteDatasource});

  @override
  Future<Either<Failure, List<MapboxPlacesEntity>>> searchPlaces({
    required String query,
    required String sessionToken,
    required String mapboxToken,
    String? country,
    int? limit,
  }) async {
    try {
      final places = await searchPlacesRemoteDatasource.searchPlaces(
        query,
        sessionToken,
        mapboxToken,
        country,
        limit,
      );
      final entities = places.map((place) => place.toEntity()).toList();
      return Right(entities);
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
