import 'package:flutter_application/config/di/di_imports.dart';
import 'package:flutter_application/core/network/api_constants.dart';
import 'package:flutter_application/features/personalization/data/model/personalization_model.dart';

class PersonalizationRemoteDatasource {
  final ApiClient apiClient;

  PersonalizationRemoteDatasource({required this.apiClient});

  Future<void> createUserProfile(PersonalizationModel request) async {
    await apiClient.post(
      ApiConstants.createAccount,
      auth: true,
      data: request.toJson(),
    );
  }
}
