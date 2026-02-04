import 'package:flutter_application/core/network/api_client.dart';
import 'package:flutter_application/core/network/api_constants.dart';
import 'package:flutter_application/features/report/data/model/ascendant_response_model.dart';
import 'package:flutter_application/features/report/data/model/planet_positions_response_model.dart';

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
}
