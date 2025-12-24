import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/home/domain/entities/cosmic_insight_entity.dart';
import 'package:flutter_application/features/home/domain/entities/daily_guidance_entity.dart';
import 'package:flutter_application/features/home/domain/entities/elemental_insight_entity.dart';
import 'package:flutter_application/features/home/domain/entities/lunar_info_entity.dart';
import 'package:flutter_application/features/home/domain/entities/natal_summary_entity.dart';
import 'package:flutter_application/features/home/domain/entities/planetary_hours_entity.dart';
import 'package:flutter_application/features/shared/domain/entities/user_entities.dart';

abstract class HomeRepository {
  Future<Either<Failure, NatalSummaryEntity>> getNatalSummary();
  Future<Either<Failure, List<PlanetaryHoursEntity>>> fetchPlanetaryHours();
  Future<Either<Failure, ElementalInsightEntity>> fetchElementalInsight(
    int timezone,
  );
  Future<Either<Failure, CosmicInsightEntity>> fetchCosmicInsight();
  Future<Either<Failure, DailyGuidanceEntity>> fetchDailyGuidance(int timezone);
  Future<Either<Failure, LunarInfoEntity>> fetchLunarInfo(int timezone);
  Future<UserEntities?> getCachedUser();
}
