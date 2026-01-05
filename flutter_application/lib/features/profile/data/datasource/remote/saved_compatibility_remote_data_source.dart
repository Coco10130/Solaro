import 'package:flutter_application/config/di/di_imports.dart';
import 'package:flutter_application/core/network/api_constants.dart';
import 'package:flutter_application/features/profile/data/model/saved_compatibility_model.dart';

class SavedCompatibilityRemoteDataSource {
  final ApiClient apiClient;

  SavedCompatibilityRemoteDataSource({required this.apiClient});

  Future<List<SavedCompatibilityModel>> getSaveCompatibility() async {
    final response = await apiClient.get(
      ApiConstants.getSaveCompatibility,
      auth: true,
    );
    final List data = response.data['data'];
    return data.map((e) => SavedCompatibilityModel.fromJson(e)).toList();
  }
}
