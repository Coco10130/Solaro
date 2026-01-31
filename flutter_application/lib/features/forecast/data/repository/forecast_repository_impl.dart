import 'package:dartz/dartz.dart';

import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/utils/repository_request.dart';
import 'package:flutter_application/features/forecast/data/datasource/remote/forecast_remote_data_source.dart';

import 'package:flutter_application/features/forecast/domain/entity/main_theme_entity.dart';

import '../../domain/repository/forecast_repository.dart';

class ForecastRepositoryImpl implements ForecastRepository {
  final ForecastRemoteDataSource forecastRemoteDataSource;

  ForecastRepositoryImpl({required this.forecastRemoteDataSource});

  @override
  Future<Either<Failure, MainThemeEntity>> getMainTheme() {
    return repoRequest(() => forecastRemoteDataSource.getMainTheme());
  }
}
