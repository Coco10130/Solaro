import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/connect/domain/entity/check_compatibility_entity.dart';
import 'package:flutter_application/features/connect/domain/entity/check_compatibility_response_entity.dart';

abstract class CompatibilityRepository {
  Future<Either<Failure, CheckCompatibilityResponseEntity>> checkCompatibility(
    CheckCompatibilityEntity request,
  );

  Future<Either<Failure, void>> saveCompatibilityMatch(String cachedResultId);
}
