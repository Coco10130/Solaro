import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/home/domain/entity/daily_cosmic_insight_entity.dart';
import 'package:flutter_application/features/home/domain/repository/home_repository.dart';

class DailyCosmicInsightUseCase
    extends UseCase<DailyCosmicInsightEntity, int> {
  final HomeRepository _homeRepository;

  DailyCosmicInsightUseCase(this._homeRepository);

  @override
  Future<Either<Failure, DailyCosmicInsightEntity>> call({
    required int params,
  }) {
    return _homeRepository.getDailyCosmicInsights(params);
  }
}
