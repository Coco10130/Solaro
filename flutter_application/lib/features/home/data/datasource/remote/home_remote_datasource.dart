import '../../../../../core/network/api_client.dart';
import '../../../../../core/network/api_constants.dart';
import '../../model/daily_horoscope_response_model.dart';

class HomeRemoteDatasource {
  final ApiClient apiClient;

  HomeRemoteDatasource({required this.apiClient});

  Future<DailyHoroscopeResponseModel> getDailyHoroscope() async {
    final response = await apiClient.get(
      ApiConstants.getDailyHoroscope,
      auth: true,
    );
    return DailyHoroscopeResponseModel.fromJson(response.data['data']);
  }
}
