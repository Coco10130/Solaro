import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/personalization/domain/entities/mapbox_places_entity.dart';

abstract class PlacesRepository {
  // Future<Either<Failure, List<MapboxPlacesEntity>>> searchPlaces({
  //   required String query,
  //   required String sessionToken,
  //   required String mapboxToken,
  //   String? country,
  //   int? limit,
  // });

  // Future<Either<Failure, MapboxPlacesEntity>> retrievePlaces({
  //   required String mapboxId,
  //   required String sessionToken,
  //   required String mapboxToken,
  // });

  Future<Either<Failure, List<MapboxPlacesEntity>>> searchPlaces({
    required String query,
  });
}
