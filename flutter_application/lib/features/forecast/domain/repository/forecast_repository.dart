import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/forecast/domain/entity/main_theme_entity.dart';

abstract class ForecastRepository {
  Future<Either<Failure, MainThemeEntity>> getMainTheme();
}
