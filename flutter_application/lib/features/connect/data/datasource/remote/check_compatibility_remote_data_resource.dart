import 'dart:convert';

import 'package:flutter_application/config/di/di_imports.dart';
import 'package:flutter_application/core/network/api_constants.dart';
import 'package:flutter_application/features/connect/data/model/check_compatibility_model.dart';
import 'package:flutter_application/features/connect/data/model/check_compatibility_response_model.dart';
import 'package:flutter_application/features/connect/data/model/person_model.dart';

class CheckCompatibilityRemoteDataResource {
  final ApiClient apiClient;

  CheckCompatibilityRemoteDataResource({required this.apiClient});

  Future<CheckCompatibilityResponseModel> checkCompatibility(
    CheckCompatibilityModel request,
  ) async {
    final formData = FormData.fromMap({
      'personA': jsonEncode((request.personA as PersonModel).toJson()),
      'personB': jsonEncode((request.personB as PersonModel).toJson()),
      'personAImage': await MultipartFile.fromFile(
        request.personAImage,
        filename: 'personA.jpg',
      ),
      'personBImage': await MultipartFile.fromFile(
        request.personBImage,
        filename: 'personB.jpg',
      ),
    });
    final response = await apiClient.post(
      ApiConstants.checkCompatibility,
      data: formData,
      auth: true,
    );
    final json = response.data;
    final model = CheckCompatibilityResponseModel.fromJson(json);
    return model;
  }

  Future<void> saveCompatibilityMatch(String cachedResultId) async {
    await apiClient.post(
      ApiConstants.saveCompatibilityMatch,
      data: {'cachedResultId': cachedResultId},
      auth: true,
    );
  }
}
