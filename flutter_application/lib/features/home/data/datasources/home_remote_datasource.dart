import 'package:flutter_application/core/network/api_client.dart';
import 'package:flutter_application/core/network/api_constants.dart';
import 'package:flutter_application/features/shared/data/model/natal_summary_model.dart';
import 'package:flutter_application/features/shared/domain/entities/natal_summary_entity.dart';

class HomeRemoteDatasource {
  final ApiClient apiClient;

  HomeRemoteDatasource({required this.apiClient});

  Future<NatalSummaryEntity> getNatalSummary() async {
    final response = await apiClient.get(ApiConstants.getNatalSummary);

    final json = response.data['data'];

    final model = NatalSummaryModel.fromJson(json);

    return model.toEntity();
  }
}
