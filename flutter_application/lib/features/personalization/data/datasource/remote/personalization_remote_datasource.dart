import 'package:flutter_application/core/network/api_client.dart';
import 'package:flutter_application/core/network/api_constants.dart';
import 'package:flutter_application/features/personalization/data/model/user_details_model.dart';

class PersonalizationRemoteDatasource {
  final ApiClient apiClient;

  PersonalizationRemoteDatasource({required this.apiClient});

  Future<void> createUserDetails(UserDetailsModel request) async {
    await apiClient.post(
      ApiConstants.createUserDetails,
      auth: true,
      data: request.toJson(),
    );
  }
}
