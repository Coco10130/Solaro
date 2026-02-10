import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';

import '../repository/match_repository.dart';

class SaveMatchUseCase extends UseCase<void, String> {
  final MatchRepository _matchRepository;

  SaveMatchUseCase(this._matchRepository);

  @override
  Future<Either<Failure, void>> call({required String params}) {
    return _matchRepository.saveMatch(params);
  }
}
