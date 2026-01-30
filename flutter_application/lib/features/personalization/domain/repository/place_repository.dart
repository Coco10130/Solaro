import 'package:dartz/dartz.dart';
import 'package:flutter_application/features/personalization/domain/entity/place_entity.dart';

import '../../../../core/error/failure.dart';

abstract class PlaceRepository {
  Future<Either<Failure, List<PlaceEntity>>> searchPlaces({
    required String query,
  });
}
