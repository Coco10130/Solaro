import '../../../../../core/network/api_client.dart';
import '../../../../../core/network/api_constants.dart';

class ExploreRemoteDataSource {
  final ApiClient apiClient;

  ExploreRemoteDataSource({required this.apiClient});

  Future<String> checkoutSession() async {
    final response = await apiClient.post(
      ApiConstants.checkoutSession,
      auth: true,
    );
    return response.data['data']['clientSecret'];
  }
}
