import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';

import '../../data/model/places_model.dart' show PlacesModel;

abstract class PlacesRepository {
  Future<Either<Failure, List<PlacesModel>>> searchPlaces({
    required String query,
  });
}
