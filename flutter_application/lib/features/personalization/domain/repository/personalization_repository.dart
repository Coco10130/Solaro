import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/personalization/domain/entity/personalization_entity.dart';

abstract class PersonalizationRepository {
  Future<Either<Failure, void>> createUserProfile(
    PersonalizationEntity request,
  );
}
