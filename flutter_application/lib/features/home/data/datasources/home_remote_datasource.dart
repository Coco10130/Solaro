import 'package:flutter_application/core/network/api_client.dart';
import 'package:flutter_application/core/network/api_constants.dart';
import 'package:flutter_application/features/home/data/model/daily_guidance_model.dart';
import 'package:flutter_application/features/home/data/model/elemental_insight_model.dart';
import 'package:flutter_application/features/home/data/model/natal_summary_data.dart';
import 'package:flutter_application/features/home/data/model/planetary_hours_model.dart';
import 'package:flutter_application/features/home/domain/entities/daily_guidance_entity.dart';
import 'package:flutter_application/features/home/domain/entities/elemental_insight_entity.dart';
import 'package:flutter_application/features/home/domain/entities/natal_summary_entity.dart';
import 'package:flutter_application/features/home/domain/entities/planetary_hours_entity.dart';

class HomeRemoteDatasource {
  final ApiClient apiClient;

  HomeRemoteDatasource({required this.apiClient});

  Future<NatalSummaryEntity> getNatalSummary() async {
    final response = await apiClient.get(ApiConstants.natalSummaryEndpoint);

    final json = response.data['data'];

    final model = NatalSummaryModel.fromJson(json);

    return model.toEntity();
  }

  Future<List<PlanetaryHoursEntity>> fetchPlanetaryHours() async {
    final response = await apiClient.get(ApiConstants.planetaryEndpoint);

    final List data = response.data["data"];

    return data.map((e) => PlanetaryHoursModel.fromJson(e).toEntity()).toList();
  }

  Future<ElementalInsightEntity> fetchElementalInsight() async {
    final response = await apiClient.get(ApiConstants.elementalInsightEndpoint);

    final data = response.data['data'];

    final model = ElementalInsightModel.fromJson(data);

    return model.toEntity();
  }

  Future<DailyGuidanceEntity> fetchDailyGuidance(int timezone) async {
    final response = await apiClient.post(
      ApiConstants.dailyGuidanceEndpoint,
      data: {'timezone': timezone},
    );

    final data = response.data['data'];

    final model = DailyGuidanceModel.fromJson(data);

    return model.toEntity();
  }
}
