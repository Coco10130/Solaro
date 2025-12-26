import 'dart:developer';

import 'package:flutter_application/core/network/api_client.dart';
import 'package:flutter_application/core/network/api_constants.dart';
import 'package:flutter_application/features/auth/domain/entities/user_entities.dart';
import 'package:flutter_application/features/home/data/model/cosmic_insight_model.dart';
import 'package:flutter_application/features/home/data/model/daily_guidance_model.dart';
import 'package:flutter_application/features/home/data/model/elemental_insight_model.dart';
import 'package:flutter_application/features/home/data/model/lunar_info_model.dart';
import 'package:flutter_application/features/home/data/model/natal_summary_data.dart';
import 'package:flutter_application/features/home/data/model/cosmic_tips_model.dart';
import 'package:flutter_application/features/home/data/model/planetaryHours/planetary_hours_info_model.dart';
import 'package:flutter_application/features/home/data/model/planetaryHours/planetary_hours_model.dart';
import 'package:flutter_application/features/home/domain/entities/cosmic_insight_entity.dart';
import 'package:flutter_application/features/home/domain/entities/cosmic_tips_entity.dart';
import 'package:flutter_application/features/home/domain/entities/daily_guidance_entity.dart';
import 'package:flutter_application/features/home/domain/entities/elemental_insight_entity.dart';
import 'package:flutter_application/features/home/domain/entities/lunar_info_entity.dart';
import 'package:flutter_application/features/home/domain/entities/natal_summary_entity.dart';
import 'package:flutter_application/features/home/domain/entities/planetaryEntities/planetary_hours_entity.dart';
import 'package:flutter_application/features/home/domain/entities/planetaryEntities/planetary_hours_info_entity.dart';

class HomeRemoteDatasource {
  final ApiClient apiClient;

  HomeRemoteDatasource({required this.apiClient});

  Future<NatalSummaryEntity> getNatalSummary() async {
    final response = await apiClient.get(
      ApiConstants.natalSummaryEndpoint,
      auth: true,
    );

    final json = response.data['data'];

    final model = NatalSummaryModel.fromJson(json);

    return model.toEntity();
  }

  Future<List<PlanetaryHoursEntity>> fetchPlanetaryHours() async {
    final response = await apiClient.get(
      ApiConstants.planetaryEndpoint,
      auth: true,
    );

    final List data = response.data["data"];

    return data.map((e) => PlanetaryHoursModel.fromJson(e).toEntity()).toList();
  }

  Future<ElementalInsightEntity> fetchElementalInsight(int timezone) async {
    final response = await apiClient.post(
      ApiConstants.elementalInsightEndpoint,
      auth: true,
      data: {'timezone': timezone},
    );

    final data = response.data['data'];

    final model = ElementalInsightModel.fromJson(data);

    return model.toEntity();
  }

  Future<DailyGuidanceEntity> fetchDailyGuidance(int timezone) async {
    final response = await apiClient.post(
      ApiConstants.dailyGuidanceEndpoint,
      data: {'timezone': timezone},
      auth: true,
    );

    final data = response.data['data'];

    final model = DailyGuidanceModel.fromJson(data);

    return model.toEntity();
  }

  Future<CosmicInsightEntity> fetchCosmicInsight() async {
    final response = await apiClient.get(
      ApiConstants.cosmicInsightEndpoint,
      auth: true,
    );

    final data = response.data['data'];
    log('Cosmic Insight Data: $data');

    final model = CosmicInsightModel.fromJson(data);

    return model.toEntity();
  }

  Future<LunarInfoEntity> fetchLunarInfo(int timezone) async {
    final response = await apiClient.post(
      ApiConstants.lunarInfoEndpoint,
      data: {'timezone': timezone},
      auth: true,
    );

    final data = response.data['data'];

    final model = LunarInfoModel.fromJson(data);

    return model.toEntity();
  }

  Future<PlanetaryHoursInfoEntity> fetchPlanetaryHoursInfo(
    String planet,
  ) async {
    final response = await apiClient.get(
      ApiConstants.fetchPlanetaryHoursInfo(planet),
      auth: true,
    );
    final data = response.data['data'];
    final model = PlanetaryHoursInfoModel.fromJson(data);
    return model.toEntity();
  }

  Future<List<CosmicTipsEntity>> fetchCosmicTips(int timezone) async {
    final response = await apiClient.post(
      ApiConstants.cosmicTipsEndpoint,
      data: {'timezone': timezone},
      auth: true,
    );

    final List data = response.data['data'];

    return data.map((e) => CosmicTipsModel.fromJson(e).toEntity()).toList();
  }

  Future<UserEntities> getUserProfile() async {
    final response = await apiClient.get(ApiConstants.getProfile, auth: true);

    final json = response.data['data'];

    final model = UserEntities.fromJson(json);

    return model.toEntity();
  }
}
