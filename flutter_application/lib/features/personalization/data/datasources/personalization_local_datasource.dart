import 'package:flutter_application/core/storage/secure_storage.dart';

import '../../../auth/data/model/auth_response_model.dart';

class PersonalizationLocalDatasource {
  final SecureStorage secureStorage;

  PersonalizationLocalDatasource({required this.secureStorage});

  Future<void> saveData(AuthResponseModel authResponse) async {
    await secureStorage.saveAuthData(
      token: authResponse.token,
      userJson: authResponse.user.toJson(),
    );
  }
}
