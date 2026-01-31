import 'package:flutter_application/core/network/api_client.dart';
import 'package:flutter_application/core/network/api_constants.dart';
import 'package:flutter_application/features/forecast/data/model/main_theme_model.dart';

class ForecastRemoteDataSource {
  final ApiClient apiClient;

  ForecastRemoteDataSource({required this.apiClient});

  Future<MainThemeModel> getMainTheme() async {
    final response = await apiClient.get(ApiConstants.getMainTheme, auth: true);
    return MainThemeModel.fromJson(response.data['data']);
  }
}
