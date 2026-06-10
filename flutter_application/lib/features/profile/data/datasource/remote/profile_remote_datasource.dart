import 'package:flutter_application/core/network/api_client.dart';
import 'package:flutter_application/core/network/api_constants.dart';
import 'package:flutter_application/features/profile/data/model/elemental_balance_model.dart';
import 'package:flutter_application/features/profile/data/model/house_placement_model.dart';
import 'package:flutter_application/features/profile/data/model/natal_chart_response_model.dart';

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

  Future<List<HousePlacementModel>> getHousePlacement() async {
    final response = await apiClient.get(
      ApiConstants.getHousePlacement,
      auth: true,
    );
    return (response.data['data'] as List)
        .map((e) => HousePlacementModel.fromJson(e))
        .toList();
  }

  Future<NatalChartResponseModel> getNatalChartResponse() async {
    final response = await apiClient.get(
      ApiConstants.getNatalChartResponse,
      auth: true,
    );
    return NatalChartResponseModel.fromJson(response.data['data']);
  }
}
