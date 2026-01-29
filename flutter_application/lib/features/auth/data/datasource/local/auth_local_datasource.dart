import 'package:flutter_application/core/storage/secure_storage.dart';

import '../../model/auth_session_model.dart';

class AuthLocalDatasource {
  final SecureStorage secureStorage;

  AuthLocalDatasource({required this.secureStorage});

  Future<void> saveTokenData(AuthSessionModel authSession) async {
    await secureStorage.saveTokenData(authSession);
  }

  Future<void> clearCachedUser() async {
    await secureStorage.deleteAuthData();
    // userBox.removeAll();
  }
}
