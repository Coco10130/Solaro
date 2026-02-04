import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/report/domain/entity/aspects_points_response_entity.dart';
import 'package:flutter_application/features/report/domain/repository/report_repository.dart';

class GetAspectPointsUseCase
    extends UseCase<AspectsPointsResponseEntity, void> {
  final ReportRepository _reportRepository;

  GetAspectPointsUseCase(this._reportRepository);

  @override
  Future<Either<Failure, AspectsPointsResponseEntity>> call({void params}) {
    return _reportRepository.getAspectsPoints();
  }
}
