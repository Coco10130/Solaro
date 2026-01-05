import 'package:flutter_application/core/network/api_client.dart';
import 'package:flutter_application/core/network/api_constants.dart';
import 'package:flutter_application/features/personalization/data/model/places_model.dart';

class PlacesRemoteDatasource {
  final ApiClient apiClient;

  PlacesRemoteDatasource({required this.apiClient});

  Future<List<PlacesModel>> searchPlaces(String query) async {
    final response = await apiClient.get(
      ApiConstants.searchLocationEndpoint,
      queryParameters: {'q': query},
    );

    final List data = response.data['data'] ?? [];

    return data.map((json) => PlacesModel.fromJson(json)).toList();
  }
}
