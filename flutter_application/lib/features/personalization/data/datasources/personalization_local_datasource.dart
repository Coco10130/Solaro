import 'package:flutter_application/core/storage/secure_storage.dart';
import 'package:flutter_application/features/shared/data/model/auth_response_model.dart';

class PersonalizationLocalDatasource {
  final SecureStorage secureStorage;

  PersonalizationLocalDatasource({required this.secureStorage});

  Future<void> saveData(AuthResponseModel token) async {
    await secureStorage.saveField('token', token.token);
  }
}
