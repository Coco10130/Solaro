import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/utils/repository_request.dart';
import 'package:flutter_application/features/home/data/datasource/remote/home_remote_datasource.dart';
import 'package:flutter_application/features/home/data/model/cosmic_tips_model.dart';
import 'package:flutter_application/features/home/data/model/daily_cosmic_insight_model.dart';
import 'package:flutter_application/features/home/data/model/daily_guidance_model.dart';
import 'package:flutter_application/features/home/data/model/daily_status_model.dart';
import 'package:flutter_application/features/home/data/model/elemental_insight_model.dart';
import 'package:flutter_application/features/home/data/model/natal_summary_model.dart';
import 'package:flutter_application/features/home/data/model/planetary_hours_info_model.dart';
import 'package:flutter_application/features/home/data/model/planetary_hours_model.dart';
import 'package:flutter_application/features/home/domain/repository/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDatasource homeRemoteDatasource;

  HomeRepositoryImpl({required this.homeRemoteDatasource});

  @override
  Future<Either<Failure, NatalSummaryModel>> getNatalSummary() {
    return repoRequest(() => homeRemoteDatasource.getNatalSummary());
  }

  @override
  Future<Either<Failure, LunarInfoModel>> getDailyStatus(int timezone) {
    return repoRequest(() => homeRemoteDatasource.getDailyStatus(timezone));
  }

  @override
  Future<Either<Failure, List<CosmicTipsModel>>> getCosmicTips(int timezone) {
    return repoRequest(() => homeRemoteDatasource.getCosmicTips(timezone));
  }

  @override
  Future<Either<Failure, List<PlanetaryHoursModel>>> fetchPlanetaryHours() {
    return repoRequest(() => homeRemoteDatasource.getPlanetaryHours());
  }

  @override
  Future<Either<Failure, DailyCosmicInsightModel>> getDailyCosmicInsights(
    int timezone,
  ) {
    return repoRequest(
      () => homeRemoteDatasource.getDailyCosmicInsights(timezone),
    );
  }

  @override
  Future<Either<Failure, ElementalInsightModel>> getElementalInsight(
    int timezone,
  ) async {
    return repoRequest(
      () => homeRemoteDatasource.getElementalInsight(timezone),
    );
  }

  @override
  Future<Either<Failure, DailyGuidanceModel>> fetchDailyGuidance(
    int timezone,
  ) async {
    return repoRequest(() => homeRemoteDatasource.getDailyGuidance(timezone));
  }

  @override
  Future<Either<Failure, PlanetaryHoursInfoModel>> fetchPlanetaryHoursInfo(
    String planet,
  ) async {
    return repoRequest(
      () => homeRemoteDatasource.getPlanetaryHoursInfo(planet),
    );
  }
}
