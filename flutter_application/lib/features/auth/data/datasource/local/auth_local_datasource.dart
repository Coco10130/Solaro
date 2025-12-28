import 'package:flutter_application/features/auth/data/model/auth_session_model.dart';

import '../../../../../core/storage/secure_storage.dart';

class AuthLocalDatasource {
  final SecureStorage secureStorage;

  AuthLocalDatasource({required this.secureStorage});

  Future<void> saveTokenData(AuthSessionModel authSession) async {
    await secureStorage.saveTokenData(authSession);
  }
}
