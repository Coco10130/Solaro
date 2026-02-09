import 'dart:developer';

import 'package:flutter_application/core/network/api_client.dart';
import 'package:flutter_application/core/network/api_constants.dart';
import 'package:flutter_application/features/forecast/data/model/compatibility_insights_model.dart';
import 'package:flutter_application/features/forecast/data/model/growth_opportunity_model.dart';
import 'package:flutter_application/features/forecast/data/model/main_theme_model.dart';
import 'package:flutter_application/features/forecast/data/model/metrics_model.dart';

import '../../model/challenge_model.dart';

class ForecastRemoteDataSource {
  final ApiClient apiClient;

  ForecastRemoteDataSource({required this.apiClient});

  Future<MainThemeModel> getMainTheme() async {
    final response = await apiClient.get(ApiConstants.getMainTheme, auth: true);
    return MainThemeModel.fromJson(response.data['data']);
  }

  Future<MetricsModel> getMetrics() async {
    final response = await apiClient.get(ApiConstants.getMetrics, auth: true);
    return MetricsModel.fromJson(response.data['data']);
  }

  Future<GrowthOpportunityModel> getGrowthOpportunity() async {
    final response = await apiClient.get(
      ApiConstants.getGrowthOpportunity,
      auth: true,
    );
    return GrowthOpportunityModel.fromJson(response.data['data']);
  }

  Future<ChallengeModel> getChallenge() async {
    final response = await apiClient.get(ApiConstants.getChallenge, auth: true);
    return ChallengeModel.fromJson(response.data['data']);
  }

  Future<CompatibilityInsightsModel> getCompatibilityInsights() async {
    final response = await apiClient.get(
      ApiConstants.getCompatibilityInsights,
      auth: true,
    );
    final data = response.data['data'];
    log("Compatibility Insights Response: $data");
    return CompatibilityInsightsModel.fromJson(data);
  }
}
