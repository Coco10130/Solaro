import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/ask_the_stars/domain/entity/history_entity.dart';
import 'package:flutter_application/features/ask_the_stars/domain/repository/ask_the_stars_repository.dart';

class GetHistoryUseCase extends UseCase<List<HistoryEntity>, void> {
  final AskTheStarsRepository _askTheStarsRepository;

  GetHistoryUseCase(this._askTheStarsRepository);

  @override
  Future<Either<Failure, List<HistoryEntity>>> call({void params}) {
    return _askTheStarsRepository.getHistory();
  }
}
