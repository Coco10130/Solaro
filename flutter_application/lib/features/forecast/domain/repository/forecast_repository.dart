import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/forecast/domain/entity/challenge_entity.dart';
import 'package:flutter_application/features/forecast/domain/entity/growth_opportunity_entity.dart';
import 'package:flutter_application/features/forecast/domain/entity/main_theme_entity.dart';

import '../entity/compatibility_insights_entity.dart';
import '../entity/metrics_entity.dart';

abstract class ForecastRepository {
  Future<Either<Failure, MainThemeEntity>> getMainTheme();
  Future<Either<Failure, MetricsEntity>> getMetrics();
  Future<Either<Failure, GrowthOpportunityEntity>> getGrowthOpportunity();
  Future<Either<Failure, ChallengeEntity>> getChallenge();
  Future<Either<Failure, CompatibilityInsightsEntity>> getCompatibilityInsights();
}
