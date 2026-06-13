import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entity/match_history_response_entity.dart';

abstract class SettingsRepository {
  Future<Either<Failure, List<MatchHistoryResponseEntity>>> getMatchHistory();
}
