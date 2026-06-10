import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/forecast/domain/repository/forecast_repository.dart';

import '../entity/compatibility_insights_entity.dart';

class GetCompatibilityInsightsUseCase
    extends UseCase<CompatibilityInsightsEntity, void> {
  final ForecastRepository _forecastRepository;

  GetCompatibilityInsightsUseCase(this._forecastRepository);

  @override
  Future<Either<Failure, CompatibilityInsightsEntity>> call({void params}) {
    return _forecastRepository.getCompatibilityInsights();
  }
}
