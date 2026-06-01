import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/utils/repository_request.dart';
import 'package:flutter_application/features/report/data/datasource/remote/report_remote_datasource.dart';
import 'package:flutter_application/features/report/data/model/ascendant_response_model.dart';
import 'package:flutter_application/features/report/data/model/natal_planet_details_model.dart';
import 'package:flutter_application/features/report/data/model/planet_positions_response_model.dart';
import 'package:flutter_application/features/report/data/model/saved_matches_response_model.dart';
import 'package:flutter_application/features/report/domain/entity/chart_planet_entity.dart';
import 'package:flutter_application/features/report/domain/repository/report_repository.dart';

import '../model/aspect_points_response_model.dart';

class ReportRepositoryImpl implements ReportRepository {
  final ReportRemoteDatasource reportRemoteDatasource;

  ReportRepositoryImpl({required this.reportRemoteDatasource});

  @override
  Future<Either<Failure, PlanetPositionsResponseModel>> getPlanetPositions() {
    return repoRequest(() => reportRemoteDatasource.getPlanetPositions());
  }

  @override
  Future<Either<Failure, AscendantResponseModel>> getAscendant() {
    return repoRequest(() => reportRemoteDatasource.getAscendant());
  }

  @override
  Future<Either<Failure, AspectPointsResponseModel>> getAspectsPoints() {
    return repoRequest(() => reportRemoteDatasource.getAspectPoints());
  }

  @override
  Future<Either<Failure, List<SavedMatchesResponseModel>>> getSavedMatches() {
    return repoRequest(() => reportRemoteDatasource.getSavedMatches());
  }

  @override
  Future<Either<Failure, List<ChartPlanetEntity>>> getChartPlanets() {
    return repoRequest(() => reportRemoteDatasource.getChartPlanets());
  }

  @override
  Future<Either<Failure, NatalPlanetDetailsModel>> getNatalPlanetsDetails(
    String planet,
  ) {
    return repoRequest(
      () => reportRemoteDatasource.getNatalPlanetsDetails(planet),
    );
  }
}
