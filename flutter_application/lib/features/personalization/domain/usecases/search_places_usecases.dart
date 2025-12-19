import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/personalization/domain/entities/mapbox_places_entity.dart';
import 'package:flutter_application/features/personalization/domain/repositories/search_places_repository.dart';

class SearchPlacesUsecases {
  final SearchPlacesRepository searchPlacesRepository;

  SearchPlacesUsecases({required this.searchPlacesRepository});

  Future<Either<Failure, List<MapboxPlacesEntity>>> searchPlaces({
    required String query,
    required String sessionToken,
    required String mapboxToken,
    String? country,
    int? limit,
  }) {
    return searchPlacesRepository.searchPlaces(
      query: query,
      sessionToken: sessionToken,
      mapboxToken: mapboxToken,
      country: country,
      limit: limit,
    );
  }
}
