import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/personalization/domain/entities/mapbox_places_entity.dart';
import 'package:flutter_application/features/personalization/domain/repositories/places_repository.dart';

class RetrievePlaceUsecases {
  final PlacesRepository placesRepository;

  RetrievePlaceUsecases({required this.placesRepository});

  // Future<Either<Failure, MapboxPlacesEntity>> retrievePlaces({
  //   required String mapboxId,
  //   required String sessionToken,
  //   required String mapboxToken,
  // }) {
  //   return placesRepository.retrievePlaces(
  //     mapboxId: mapboxId,
  //     sessionToken: sessionToken,
  //     mapboxToken: mapboxToken,
  //   );
  // }
}
