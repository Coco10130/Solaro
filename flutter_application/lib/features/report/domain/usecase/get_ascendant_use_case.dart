import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/report/domain/entity/ascendant_response_entity.dart';
import 'package:flutter_application/features/report/domain/repository/report_repository.dart';

class GetAscendantUseCase extends UseCase<AscendantResponseEntity, void> {
  final ReportRepository _reportRepository;

  GetAscendantUseCase(this._reportRepository);

  @override
  Future<Either<Failure, AscendantResponseEntity>> call({void params}) {
    return _reportRepository.getAscendant();
  }
}
