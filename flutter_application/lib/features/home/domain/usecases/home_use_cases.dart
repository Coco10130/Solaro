import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/home/domain/entities/cosmic_insight_entity.dart';
import 'package:flutter_application/features/home/domain/entities/cosmic_tips_entity.dart';
import 'package:flutter_application/features/home/domain/entities/daily_guidance_entity.dart';
import 'package:flutter_application/features/home/domain/entities/elemental_insight_entity.dart';
import 'package:flutter_application/features/home/domain/entities/lunar_info_entity.dart';
import 'package:flutter_application/features/home/domain/entities/natal_summary_entity.dart';
import 'package:flutter_application/features/home/domain/entities/planetaryEntities/planetary_hours_entity.dart';
import 'package:flutter_application/features/home/domain/entities/planetaryEntities/planetary_hours_info_entity.dart';
import 'package:flutter_application/features/home/domain/repositories/home_repository.dart';

import '../../../auth/domain/entities/user_entities.dart';

class HomeUseCases {
  final HomeRepository homeRepository;

  HomeUseCases({required this.homeRepository});

  Future<Either<Failure, NatalSummaryEntity>> getNatalSummary() {
    return homeRepository.getNatalSummary();
  }

  Future<Either<Failure, List<PlanetaryHoursEntity>>> fetchPlanetaryHours() {
    return homeRepository.fetchPlanetaryHours();
  }

  Future<Either<Failure, ElementalInsightEntity>> fetchElementalInsight(
    int timezone,
  ) {
    return homeRepository.fetchElementalInsight(timezone);
  }

  Future<Either<Failure, DailyGuidanceEntity>> fetchDailyGuidance(
    int timezone,
  ) {
    return homeRepository.fetchDailyGuidance(timezone);
  }

  // Future<UserEntities?> getCachedUser() {
  //   return homeRepository.getCachedUser();
  // }

  Future<Either<Failure, CosmicInsightEntity>> fetchCosmicInsight(
    int timezone,
  ) {
    return homeRepository.fetchCosmicInsight(timezone);
  }

  Future<Either<Failure, LunarInfoEntity>> fetchLunarInfo(int timezone) {
    return homeRepository.fetchLunarInfo(timezone);
  }

  Future<Either<Failure, PlanetaryHoursInfoEntity>> fetchPlanetaryHoursInfo(
    String planet,
  ) {
    return homeRepository.fetchPlanetaryHoursInfo(planet);
  }

  Future<Either<Failure, List<CosmicTipsEntity>>> fetchCosmicTips(
    int timezone,
  ) {
    return homeRepository.fetchCosmicTips(timezone);
  }

  Future<Either<Failure, UserEntities>> getUserProfile() {
    return homeRepository.getUserProfile();
  }
}
