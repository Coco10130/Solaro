import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/profile/domain/entity/saved_compatibility_entity.dart';

abstract class SavedCompatibilityRepository {
  Future<Either<Failure, List<SavedCompatibilityEntity>>> getSaveCompatibility();
}
