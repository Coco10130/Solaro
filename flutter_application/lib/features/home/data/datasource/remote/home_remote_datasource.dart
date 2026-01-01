import 'package:flutter_application/core/network/api_client.dart';
import 'package:flutter_application/core/network/api_constants.dart';
import 'package:flutter_application/features/home/data/model/cosmic_tips_model.dart';
import 'package:flutter_application/features/home/data/model/daily_cosmic_insight_model.dart';
import 'package:flutter_application/features/home/data/model/daily_guidance_model.dart';
import 'package:flutter_application/features/home/data/model/daily_status_model.dart';
import 'package:flutter_application/features/home/data/model/elemental_insight_model.dart';
import 'package:flutter_application/features/home/data/model/natal_summary_model.dart';
import 'package:flutter_application/features/home/data/model/planetary_hours_info_model.dart';
import 'package:flutter_application/features/home/data/model/planetary_hours_model.dart';

class HomeRemoteDatasource {
  final ApiClient apiClient;

  HomeRemoteDatasource({required this.apiClient});

  Future<NatalSummaryModel> getNatalSummary() async {
    final response = await apiClient.get(
      ApiConstants.natalSummaryEndpoint,
      auth: true,
    );
    final json = response.data['data'];
    final model = NatalSummaryModel.fromJson(json);
    return model;
  }

  Future<LunarInfoModel> getDailyStatus(int timezone) async {
    final response = await apiClient.post(
      ApiConstants.dailyStatus,
      data: {'timezone': timezone},
      auth: true,
    );
    final json = response.data['data'];
    final model = LunarInfoModel.fromJson(json);
    return model;
  }

  Future<List<CosmicTipsModel>> getCosmicTips(int timezone) async {
    final response = await apiClient.post(
      ApiConstants.cosmicTipsEndpoint,
      data: {'timezone': timezone},
      auth: true,
    );
    final List data = response.data['data'];
    return data.map((e) => CosmicTipsModel.fromJson(e)).toList();
  }

  Future<List<PlanetaryHoursModel>> getPlanetaryHours() async {
    final response = await apiClient.get(
      ApiConstants.planetaryEndpoint,
      auth: true,
    );
    final List data = response.data['data'];
    return data.map((e) => PlanetaryHoursModel.fromJson(e)).toList();
  }

  Future<DailyCosmicInsightModel> getDailyCosmicInsights(int timezone) async {
    final response = await apiClient.post(
      ApiConstants.cosmicInsightEndpoint,
      data: {'timezone': timezone},
      auth: true,
    );
    final data = response.data['data'];
    final model = DailyCosmicInsightModel.fromJson(data);
    return model;
  }

  Future<ElementalInsightModel> getElementalInsight(int timezone) async {
    final response = await apiClient.post(
      ApiConstants.elementalInsightEndpoint,
      data: {'timezone': timezone},
      auth: true,
    );
    final data = response.data['data'];
    final model = ElementalInsightModel.fromJson(data);
    return model;
  }

  Future<DailyGuidanceModel> getDailyGuidance(int timezone) async {
    final response = await apiClient.post(
      ApiConstants.dailyGuidanceEndpoint,
      data: {'timezone': timezone},
      auth: true,
    );
    final data = response.data['data'];
    final model = DailyGuidanceModel.fromJson(data);
    return model;
  }

  Future<PlanetaryHoursInfoModel> getPlanetaryHoursInfo(String planet) async {
    final response = await apiClient.get(
      ApiConstants.fetchPlanetaryHoursInfo(planet),
      auth: true,
    );
    final data = response.data['data'];
    final model = PlanetaryHoursInfoModel.fromJson(data);
    return model;
  }
}
