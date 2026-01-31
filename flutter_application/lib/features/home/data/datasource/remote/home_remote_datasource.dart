import 'package:flutter_application/features/home/data/model/daily_affirmation_model.dart';

import '../../../../../core/network/api_client.dart';
import '../../../../../core/network/api_constants.dart';
import '../../model/daily_horoscope_response_model.dart';
import '../../model/personal_number_model.dart';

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

  Future<DailyAffirmationModel> getDailyAffirmation() async {
    final response = await apiClient.get(
      ApiConstants.getDailyAffirmation,
      auth: true,
    );
    return DailyAffirmationModel.fromJson(response.data['data']);
  }

  Future<PersonalNumberModel> getPersonalNumber() async {
    final response = await apiClient.get(
      ApiConstants.getPersonalNumber,
      auth: true,
    );
    return PersonalNumberModel.fromJson(response.data);
  }
}
