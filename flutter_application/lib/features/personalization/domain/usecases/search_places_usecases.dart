import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/personalization/domain/entities/mapbox_places_entity.dart';
import 'package:flutter_application/features/personalization/domain/repositories/places_repository.dart';

class SearchPlacesUsecases {
  final PlacesRepository placesRepository;

  SearchPlacesUsecases({required this.placesRepository});

  Future<Either<Failure, List<MapboxPlacesEntity>>> searchPlaces({
    required String query,
  }) async {
    return placesRepository.searchPlaces(query: query);
  }

  // Future<Either<Failure, List<MapboxPlacesEntity>>> searchPlaces({
  //   required String query,
  //   required String sessionToken,
  //   required String mapboxToken,
  //   String? country,
  //   int? limit,
  // }) {
  //   return placesRepository.searchPlaces(
  //     query: query,
  //     sessionToken: sessionToken,
  //     mapboxToken: mapboxToken,
  //     country: country,
  //     limit: limit,
  //   );
  // }
}
