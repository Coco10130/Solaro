import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/report/domain/entity/natal_chart_entity.dart';
import 'package:flutter_application/features/report/domain/repository/report_repository.dart';

class GetNatalChartUseCase extends UseCase<NatalChartEntity, void> {
  final ReportRepository _reportRepository;

  GetNatalChartUseCase(this._reportRepository);

  @override
  Future<Either<Failure, NatalChartEntity>> call({void params}) {
    return _reportRepository.getNatalChart();
  }
}
