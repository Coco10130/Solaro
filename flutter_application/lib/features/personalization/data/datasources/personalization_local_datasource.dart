import 'package:flutter_application/core/storage/secure_storage.dart';
import 'package:flutter_application/features/shared/data/model/token_model.dart';

class PersonalizationLocalDatasource {
  final SecureStorage secureStorage;

  PersonalizationLocalDatasource({required this.secureStorage});

  Future<void> saveData(TokenModel token) async {
    await secureStorage.saveField('token', token.token);
  }
}
