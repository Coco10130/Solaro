import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/report/domain/entity/chart_planet_entity.dart';
import 'package:flutter_application/features/report/domain/entity/natal_planet_details_entity.dart';

import '../entity/ascendant_response_entity.dart';
import '../entity/aspects_points_response_entity.dart';
import '../entity/planet_positions_response_entity.dart';
import '../entity/saved_matches_response_entity.dart';

abstract class ReportRepository {
  Future<Either<Failure, PlanetPositionsResponseEntity>> getPlanetPositions();
  Future<Either<Failure, AscendantResponseEntity>> getAscendant();
  Future<Either<Failure, AspectsPointsResponseEntity>> getAspectsPoints();
  Future<Either<Failure, List<SavedMatchesResponseEntity>>> getSavedMatches();
  Future<Either<Failure, List<ChartPlanetEntity>>> getChartPlanets();
  Future<Either<Failure, NatalPlanetDetailsEntity>> getNatalPlanetsDetails(String planet);
}
