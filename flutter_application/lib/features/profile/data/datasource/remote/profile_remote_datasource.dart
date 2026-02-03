import 'package:flutter_application/core/network/api_client.dart';
import 'package:flutter_application/core/network/api_constants.dart';
import 'package:flutter_application/features/profile/data/model/elemental_balance_model.dart';

class ProfileRemoteDatasource {
  final ApiClient apiClient;

  ProfileRemoteDatasource({required this.apiClient});

  Future<ElementalBalanceModel> getElementalBalance() async {
    final response = await apiClient.get(
      ApiConstants.getElementalBalance,
      auth: true,
    );
    return ElementalBalanceModel.fromJson(response.data['data']);
  }
}
