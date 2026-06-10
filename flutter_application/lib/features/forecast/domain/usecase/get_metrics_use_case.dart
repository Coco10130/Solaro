import 'package:dartz/dartz.dart';

import 'package:flutter_application/core/error/failure.dart';

import '../../../../core/usecase/usecase.dart';
import '../entity/metrics_entity.dart';
import '../repository/forecast_repository.dart';

class GetMetricsUseCase extends UseCase<MetricsEntity, void> {
  final ForecastRepository _forecastRepository;

  GetMetricsUseCase(this._forecastRepository);

  @override
  Future<Either<Failure, MetricsEntity>> call({void params}) {
    return _forecastRepository.getMetrics();
  }
}
