import 'dart:developer';

import 'package:flutter_application/core/storage/secure_storage.dart';

import '../../../auth/data/model/auth_response_model.dart';

class PersonalizationLocalDatasource {
  final SecureStorage secureStorage;

  PersonalizationLocalDatasource({required this.secureStorage});

  Future<void> saveData(AuthResponseModel authResponse) async {
    log('LOCAL_DS: Saving auth data');
    log('LOCAL_DS: Token: ${authResponse.token.substring(0, 20)}...');

    await secureStorage.saveAuthData(token: authResponse.token);

    log('LOCAL_DS: Save completed');
  }

  Future<AuthResponseModel?> getData() async {
    final data = await secureStorage.getAuthData();
    if (data == null) return null;
    return AuthResponseModel.fromJson(data);
  }
}
