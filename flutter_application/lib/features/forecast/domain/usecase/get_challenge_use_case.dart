import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/forecast/domain/entity/challenge_entity.dart';

import '../repository/forecast_repository.dart';

class GetChallengeUseCase extends UseCase<ChallengeEntity, void> {
  final ForecastRepository _forecastRepository;

  GetChallengeUseCase(this._forecastRepository);

  @override
  Future<Either<Failure, ChallengeEntity>> call({void params}) {
    return _forecastRepository.getChallenge();
  }
}
