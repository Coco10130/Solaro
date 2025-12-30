import 'package:flutter_application/core/network/api_client.dart';
import 'package:flutter_application/core/network/api_constants.dart';
import 'package:flutter_application/features/home/data/model/natal_summary_model.dart';

class HomeRemoteDatasource {
  final ApiClient apiClient;

  HomeRemoteDatasource({required this.apiClient});

  Future<NatalSummaryModel> getNatalSummary() async {
    final response = await apiClient.get(
      ApiConstants.natalSummaryEndpoint,
      auth: true,
    );

    final json = response.data['data'];

    final model = NatalSummaryModel.fromJson(json);

    return model;
  }
}
