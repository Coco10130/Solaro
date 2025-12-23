import 'package:flutter_application/core/network/api_client.dart';
import 'package:flutter_application/core/network/api_constants.dart';
import 'package:flutter_application/features/personalization/data/model/mapbox_places_model.dart';

class PlacesRemoteDatasource {
  final ApiClient apiClient;

  PlacesRemoteDatasource({required this.apiClient});

  Future<List<MapboxPlacesModel>> searchPlaces(String query) async {
    final response = await apiClient.get(
      ApiConstants.searchLocationEndpoint,
      queryParameters: {'q': query},
    );

    final List data = response.data['data'] ?? [];

    return data.map((json) => MapboxPlacesModel.fromJson(json)).toList();
  }

  // Future<List<MapboxPlacesModel>> searchPlaces(
  //   String query,
  //   String sessionToken,
  //   String mapboxToken,
  //   String? country,
  //   int? limit,
  // ) async {
  //   final response = await apiClient.get(
  //     ApiConstants.mapboxUriSearch,
  //     queryParameters: {
  //       'q': query,
  //       'limit': limit ?? 5,
  //       if (country != null) 'country': country,
  //       'language': 'en',
  //       'session_token': sessionToken,
  //       'access_token': mapboxToken,
  //     },
  //   );
  //   final List suggestions = response.data['suggestions'] ?? [];
  //   return suggestions.map((json) => MapboxPlacesModel.fromJson(json)).toList();
  // }

  // Future<MapboxPlacesModel> retrievePlaces(
  //   String mapboxId,
  //   String mapboxToken,
  //   String sessionToken,
  // ) async {
  //   final response = await apiClient.get(
  //     '${ApiConstants.mapboxUriRetrieve}/$mapboxId',
  //     queryParameters: {
  //       'session_token': sessionToken,
  //       'access_token': mapboxToken,
  //     },
  //   );
  //   return MapboxPlacesModel.fromJson(response.data['features'][0]);
  // }
}
