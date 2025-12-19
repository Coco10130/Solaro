import 'package:flutter_application/core/storage/secure_storage.dart';
import 'package:flutter_application/features/auth/data/models/token_model.dart';

class AuthLocalDatasource {
  final SecureStorage secureStorage;

  AuthLocalDatasource({required this.secureStorage});

  Future<void> saveData(TokenModel token) async {
    await secureStorage.saveField('token', token.token);
  }
}
