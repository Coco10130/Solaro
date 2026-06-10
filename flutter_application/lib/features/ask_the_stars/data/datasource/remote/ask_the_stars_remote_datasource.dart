import 'package:flutter_application/features/ask_the_stars/data/model/ask_the_stars_model.dart';
import 'package:flutter_application/features/ask_the_stars/data/model/ask_the_stars_response_model.dart';
import 'package:flutter_application/features/ask_the_stars/data/model/history_model.dart';

import '../../../../../core/network/api_client.dart';
import '../../../../../core/network/api_constants.dart';

class AskTheStarsRemoteDatasource {
  final ApiClient apiClient;

  AskTheStarsRemoteDatasource({required this.apiClient});

  Future<AskTheStarsResponseModel> sendMessage(AskTheStarsModel request) async {
    final response = await apiClient.post(
      ApiConstants.sendMessage,
      data: {"question": request.message, "timezone": request.timezone},
      auth: true,
    );

    final json = response.data['data'];
    return AskTheStarsResponseModel.fromJson(json);
  }

  Future<List<HistoryModel>> getHistory() async {
    final response = await apiClient.get(ApiConstants.getHistory, auth: true);
    return (response.data['data'] as List)
        .map((e) => HistoryModel.fromJson(e))
        .toList();
  }
}
