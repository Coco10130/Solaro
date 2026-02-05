import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/match/domain/entity/match_entity.dart';
import 'package:flutter_application/features/match/domain/repository/match_repository.dart';

import '../entity/match_response_entity.dart';

class PostMatchUseCase extends UseCase<MatchResponseEntity, MatchEntity> {
  final MatchRepository _matchRepository;

  PostMatchUseCase(this._matchRepository);

  @override
  Future<Either<Failure, MatchResponseEntity>> call({
    required MatchEntity params,
  }) {
    return _matchRepository.postMatch(params);
  }
}
