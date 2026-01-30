import 'package:flutter_application/features/personalization/data/model/place_model.dart';

import '../../../../../core/network/api_client.dart';
import '../../../../../core/network/api_constants.dart';

class PlaceRemoteDatasource {
  final ApiClient apiClient;

  PlaceRemoteDatasource({required this.apiClient});

  Future<List<PlaceModel>> searchPlaces(String query) async {
    final response = await apiClient.get(
      ApiConstants.searchLocationEndpoint,
      auth: true,
      queryParameters: {'q': query},
    );

    final List data = response.data['data'] ?? [];

    return data.map((json) => PlaceModel.fromJson(json)).toList();
  }
}
