import 'package:flutter_application/core/network/api_client.dart';
import 'package:flutter_application/core/network/api_constants.dart';
import 'package:flutter_application/features/report/data/model/ascendant_response_model.dart';
import 'package:flutter_application/features/report/data/model/chart_planet_model.dart';
import 'package:flutter_application/features/report/data/model/natal_planet_details_model.dart';
import 'package:flutter_application/features/report/data/model/planet_positions_response_model.dart';
import 'package:flutter_application/features/report/data/model/saved_matches_response_model.dart';

import '../../model/aspect_points_response_model.dart';

class ReportRemoteDatasource {
  final ApiClient apiClient;

  ReportRemoteDatasource({required this.apiClient});

  Future<PlanetPositionsResponseModel> getPlanetPositions() async {
    final response = await apiClient.get(
      ApiConstants.getPlanetPositions,
      auth: true,
    );
    return PlanetPositionsResponseModel.fromJson(response.data['data']);
  }

  Future<AscendantResponseModel> getAscendant() async {
    final response = await apiClient.get(ApiConstants.getAscendant, auth: true);
    return AscendantResponseModel.fromJson(response.data['data']);
  }

  Future<AspectPointsResponseModel> getAspectPoints() async {
    final response = await apiClient.get(
      ApiConstants.getAspectPoints,
      auth: true,
    );
    return AspectPointsResponseModel.fromJson(response.data['data']);
  }

  Future<List<SavedMatchesResponseModel>> getSavedMatches() async {
    final response = await apiClient.get(
      ApiConstants.getSavedMatches,
      auth: true,
    );
    return (response.data['data'] as List)
        .map((e) => SavedMatchesResponseModel.fromJson(e))
        .toList();
  }

  Future<List<ChartPlanetModel>> getChartPlanets() async {
    final response = await apiClient.get(
      ApiConstants.getChartPlanets,
      auth: true,
    );
    return (response.data['data'] as List)
        .map((e) => ChartPlanetModel.fromJson(e))
        .toList();
  }

  Future<NatalPlanetDetailsModel> getNatalPlanetsDetails(String planet) async {
    final response = await apiClient.get(
      ApiConstants.getNatalPlanetsDetails(planet),
      auth: true,
    );
    return NatalPlanetDetailsModel.fromJson(response.data['data']);
  }
}
