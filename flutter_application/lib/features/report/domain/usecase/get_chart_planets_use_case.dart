import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/report/domain/entity/chart_planet_entity.dart';
import 'package:flutter_application/features/report/domain/repository/report_repository.dart';

class GetChartPlanetsUseCase extends UseCase<List<ChartPlanetEntity>, void> {
  final ReportRepository _reportRepository;

  GetChartPlanetsUseCase(this._reportRepository);

  @override
  Future<Either<Failure, List<ChartPlanetEntity>>> call({void params}) {
    return _reportRepository.getChartPlanets();
  }
}
