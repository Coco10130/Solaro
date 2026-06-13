import '../../../../../core/network/api_client.dart';
import '../../../../../core/network/api_constants.dart';
import '../../model/match_history_response_model.dart';

class SettingsRemoteDataSource {
  final ApiClient apiClient;

  SettingsRemoteDataSource({required this.apiClient});

  Future<List<MatchHistoryResponseModel>> getMatchHistory() async {
    final response = await apiClient.get(
      ApiConstants.getMatchesHistory,
      auth: true,
    );
    return (response.data['data'] as List)
        .map((e) => MatchHistoryResponseModel.fromJson(e))
        .toList();
  }
}
