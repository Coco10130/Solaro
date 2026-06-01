import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/report/domain/entity/natal_planet_details_entity.dart';
import 'package:flutter_application/features/report/domain/repository/report_repository.dart';

class GetNatalPlanetDetailsUseCase
    extends UseCase<NatalPlanetDetailsEntity, String> {
  final ReportRepository _reportRepository;

  GetNatalPlanetDetailsUseCase(this._reportRepository);

  @override
  Future<Either<Failure, NatalPlanetDetailsEntity>> call({
    required String params,
  }) {
    return _reportRepository.getNatalPlanetsDetails(params);
  }
}
