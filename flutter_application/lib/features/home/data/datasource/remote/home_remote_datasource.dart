import 'package:flutter_application/core/network/api_client.dart';
import 'package:flutter_application/core/network/api_constants.dart';
import 'package:flutter_application/features/home/data/model/cosmic_tips_model.dart';
import 'package:flutter_application/features/home/data/model/daily_status_model.dart';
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

  Future<LunarInfoModel> getDailyStatus(int timezone) async {
    final response = await apiClient.post(
      ApiConstants.dailyStatus,
      data: {'timezone': timezone},
      auth: true,
    );
    final json = response.data['data'];
    final model = LunarInfoModel.fromJson(json);
    return model;
  }

  Future<List<CosmicTipsModel>> getCosmicTips(int timezone) async {
    final response = await apiClient.post(
      ApiConstants.cosmicTipsEndpoint,
      data: {'timezone': timezone},
      auth: true,
    );
    final List data = response.data['data'];
    return data.map((e) => CosmicTipsModel.fromJson(e)).toList();
  }
}
