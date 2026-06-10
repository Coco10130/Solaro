import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/forecast/domain/entity/main_theme_entity.dart';
import 'package:flutter_application/features/forecast/domain/repository/forecast_repository.dart';

class GetMainThemeUseCase extends UseCase<MainThemeEntity, void> {
  final ForecastRepository _forecastRepository;

  GetMainThemeUseCase(this._forecastRepository);

  @override
  Future<Either<Failure, MainThemeEntity>> call({void params}) {
    return _forecastRepository.getMainTheme();
  }
}
