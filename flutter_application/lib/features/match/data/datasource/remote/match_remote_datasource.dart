import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_application/core/network/api_client.dart';
import 'package:flutter_application/core/network/api_constants.dart';
import 'package:flutter_application/features/match/data/model/match_model.dart';
import 'package:flutter_application/features/match/data/model/match_response_model.dart';
import 'package:flutter_application/features/match/data/model/partner_details_model.dart';

class MatchRemoteDatasource {
  final ApiClient apiClient;

  MatchRemoteDatasource({required this.apiClient});

  Future<MatchResponseModel> postMatch(MatchModel request) async {
    final formData = FormData.fromMap({
      'personB': jsonEncode((request.personB as PartnerDetailsModel).toJson()),
      'relationshipType': request.relationshipType,
      'personBImage': await MultipartFile.fromFile(
        request.personBImage,
        filename: 'personB.jpg',
      ),
    });

    final response = await apiClient.post(
      ApiConstants.postMatch,
      data: formData,
      auth: true,
    );

    final json = response.data['data'];
    return MatchResponseModel.fromJson(json);
  }

  Future<void> saveMatch(String id) async {
    await apiClient.post(ApiConstants.saveMatch(id), auth: true);
  }
}
