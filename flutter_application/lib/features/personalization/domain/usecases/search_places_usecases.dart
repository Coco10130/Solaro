import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/personalization/domain/repositories/places_repository.dart';

import '../../data/model/places_model.dart';

class SearchPlacesUsecases {
  final PlacesRepository placesRepository;

  SearchPlacesUsecases({required this.placesRepository});

  Future<Either<Failure, List<PlacesModel>>> searchPlaces({
    required String query,
  }) async {
    return placesRepository.searchPlaces(query: query);
  }
}
