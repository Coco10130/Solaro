import 'package:flutter_application/core/network/api_client.dart';
import 'package:flutter_application/core/network/api_constants.dart';
import 'package:flutter_application/features/report/data/model/planet_positions_response_model.dart';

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
}
