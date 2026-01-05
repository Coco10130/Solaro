import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/personalization/domain/entities/places_entity.dart';
import 'package:flutter_application/features/personalization/domain/repositories/places_repository.dart';

class SearchPlacesUsecases {
  final PlacesRepository placesRepository;

  SearchPlacesUsecases({required this.placesRepository});

  Future<Either<Failure, List<PlacesEntity>>> searchPlaces({
    required String query,
  }) async {
    return placesRepository.searchPlaces(query: query);
  }
}
