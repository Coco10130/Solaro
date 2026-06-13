import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/usecase/usecase.dart';
import '../entity/match_history_response_entity.dart';
import '../repository/settings_repository.dart';

class GetMatchHistoryUseCase extends UseCase<List<MatchHistoryResponseEntity>, void> {
  final SettingsRepository repository;

  GetMatchHistoryUseCase(this.repository);

  @override
  Future<Either<Failure, List<MatchHistoryResponseEntity>>> call({void params}) {
    return repository.getMatchHistory();
  }
}
