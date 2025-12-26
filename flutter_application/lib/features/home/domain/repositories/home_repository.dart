import 'package:dartz/dartz.dart';
import 'package:flutter_application/features/home/domain/entities/cosmic_tips_entity.dart';

import '../../../../core/error/failure.dart';
import '../../../auth/domain/entities/user_entities.dart';
import '../entities/cosmic_insight_entity.dart';
import '../entities/daily_guidance_entity.dart';
import '../entities/elemental_insight_entity.dart';
import '../entities/lunar_info_entity.dart';
import '../entities/natal_summary_entity.dart';
import '../entities/planetaryEntities/planetary_hours_entity.dart';
import '../entities/planetaryEntities/planetary_hours_info_entity.dart';

abstract class HomeRepository {
  Future<Either<Failure, NatalSummaryEntity>> getNatalSummary();
  Future<Either<Failure, List<PlanetaryHoursEntity>>> fetchPlanetaryHours();
  Future<Either<Failure, ElementalInsightEntity>> fetchElementalInsight(
    int timezone,
  );
  Future<Either<Failure, CosmicInsightEntity>> fetchCosmicInsight(int timezone);
  Future<Either<Failure, DailyGuidanceEntity>> fetchDailyGuidance(int timezone);
  Future<Either<Failure, LunarInfoEntity>> fetchLunarInfo(int timezone);
  Future<Either<Failure, List<CosmicTipsEntity>>> fetchCosmicTips(int timezone);
  // Future<UserEntities?> getCachedUser();
  Future<Either<Failure, PlanetaryHoursInfoEntity>> fetchPlanetaryHoursInfo(
    String planet,
  );
  Future<Either<Failure, UserEntities>> getUserProfile();
}
