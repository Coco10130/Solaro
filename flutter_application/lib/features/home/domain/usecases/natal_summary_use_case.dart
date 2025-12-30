import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/home/domain/entity/natal_summary_entity.dart';
import 'package:flutter_application/features/home/domain/repository/home_repository.dart';

class NatalSummaryUseCase extends UseCase<NatalSummaryEntity, void> {
  final HomeRepository _homeRepository;

  NatalSummaryUseCase(this._homeRepository);

  @override
  Future<Either<Failure, NatalSummaryEntity>> call({void params}) {
    return _homeRepository.getNatalSummary();
  }
}
