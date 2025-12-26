import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/personalization/domain/entities/places_entity.dart';

abstract class PlacesRepository {
  Future<Either<Failure, List<PlacesEntity>>> searchPlaces({
    required String query,
  });
}
