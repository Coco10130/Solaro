import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/forecast/domain/entity/growth_opportunity_entity.dart';

import '../repository/forecast_repository.dart';

class GetGrowthOpportunityUseCase
    extends UseCase<GrowthOpportunityEntity, void> {
  final ForecastRepository _forecastRepository;

  GetGrowthOpportunityUseCase(this._forecastRepository);

  @override
  Future<Either<Failure, GrowthOpportunityEntity>> call({void params}) {
    return _forecastRepository.getGrowthOpportunity();
  }
}
