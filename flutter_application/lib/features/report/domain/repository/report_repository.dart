import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/report/domain/entity/planet_positions_response_entity.dart';

abstract class ReportRepository {
  Future<Either<Failure, PlanetPositionsResponseEntity>> getPlanetPositions();
}
