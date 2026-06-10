import 'package:dartz/dartz.dart';

import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/utils/repository_request.dart';
import 'package:flutter_application/features/forecast/data/datasource/remote/forecast_remote_data_source.dart';
import 'package:flutter_application/features/forecast/data/model/challenge_model.dart';
import 'package:flutter_application/features/forecast/data/model/compatibility_insights_model.dart';
import 'package:flutter_application/features/forecast/data/model/growth_opportunity_model.dart';
import 'package:flutter_application/features/forecast/data/model/main_theme_model.dart';

import '../../domain/repository/forecast_repository.dart';
import '../model/metrics_model.dart';

class ForecastRepositoryImpl implements ForecastRepository {
  final ForecastRemoteDataSource forecastRemoteDataSource;

  ForecastRepositoryImpl({required this.forecastRemoteDataSource});

  @override
  Future<Either<Failure, MainThemeModel>> getMainTheme() {
    return repoRequest(() => forecastRemoteDataSource.getMainTheme());
  }

  @override
  Future<Either<Failure, MetricsModel>> getMetrics() {
    return repoRequest(() => forecastRemoteDataSource.getMetrics());
  }

  @override
  Future<Either<Failure, GrowthOpportunityModel>> getGrowthOpportunity() {
    return repoRequest(() => forecastRemoteDataSource.getGrowthOpportunity());
  }

  @override
  Future<Either<Failure, ChallengeModel>> getChallenge() {
    return repoRequest(() => forecastRemoteDataSource.getChallenge());
  }

  @override
  Future<Either<Failure, CompatibilityInsightsModel>>
  getCompatibilityInsights() {
    return repoRequest(
      () => forecastRemoteDataSource.getCompatibilityInsights(),
    );
  }
}
