import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/personalization/domain/entities/mapbox_places_entity.dart';

abstract class SearchPlacesRepository {
  Future<Either<Failure, List<MapboxPlacesEntity>>> searchPlaces({
    required String query,
    required String sessionToken,
    required String mapboxToken,
    String? country,
    int? limit,
  });
}
