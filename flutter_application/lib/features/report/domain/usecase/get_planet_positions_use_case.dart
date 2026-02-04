import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/report/domain/entity/planet_positions_response_entity.dart';
import 'package:flutter_application/features/report/domain/repository/report_repository.dart';

class GetPlanetPositionsUseCase
    extends UseCase<PlanetPositionsResponseEntity, void> {
  final ReportRepository _reportRepository;

  GetPlanetPositionsUseCase(this._reportRepository);

  @override
  Future<Either<Failure, PlanetPositionsResponseEntity>> call({void params}) {
    return _reportRepository.getPlanetPositions();
  }
}
