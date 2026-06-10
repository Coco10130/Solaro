import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/report/domain/entity/saved_matches_response_entity.dart';

import '../repository/report_repository.dart';

class GetSavedMatchesUseCase
    extends UseCase<List<SavedMatchesResponseEntity>, void> {
  final ReportRepository _reportRepository;

  GetSavedMatchesUseCase(this._reportRepository);

  @override
  Future<Either<Failure, List<SavedMatchesResponseEntity>>> call({
    void params,
  }) {
    return _reportRepository.getSavedMatches();
  }
}
