import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/home/domain/entity/cosmic_tips_entity.dart';
import 'package:flutter_application/features/home/domain/entity/daily_cosmic_insight_entity.dart';
import 'package:flutter_application/features/home/domain/entity/daily_guidance_entity.dart';
import 'package:flutter_application/features/home/domain/entity/daily_status_entity.dart';
import 'package:flutter_application/features/home/domain/entity/elemental_insight_entity.dart';
import 'package:flutter_application/features/home/domain/entity/natal_summary_entity.dart';
import 'package:flutter_application/features/home/domain/entity/planetary_hours_entity.dart';
import 'package:flutter_application/features/home/domain/entity/planetary_hours_info_entity.dart';

abstract class HomeRepository {
  Future<Either<Failure, NatalSummaryEntity>> getNatalSummary();
  Future<Either<Failure, LunarInfoEntity>> getDailyStatus(int timezone);
  Future<Either<Failure, List<CosmicTipsEntity>>> getCosmicTips(int timezone);
  Future<Either<Failure, List<PlanetaryHoursEntity>>> fetchPlanetaryHours();
  Future<Either<Failure, DailyCosmicInsightEntity>> getDailyCosmicInsights(
    int timezone,
  );
  Future<Either<Failure, ElementalInsightEntity>> getElementalInsight(
    int timezone,
  );
  Future<Either<Failure, DailyGuidanceEntity>> fetchDailyGuidance(int timezone);
  Future<Either<Failure, PlanetaryHoursInfoEntity>> fetchPlanetaryHoursInfo(
    String planet,
  );
}
