import 'package:flutter_application/core/storage/secure_storage.dart';
import 'package:flutter_application/features/shared/data/model/auth_response_model.dart';

class AuthLocalDatasource {
  final SecureStorage secureStorage;

  AuthLocalDatasource({required this.secureStorage});

  Future<void> saveData(AuthResponseModel authResponse) async {
    await secureStorage.saveAuthData(
      token: authResponse.token,
      userJson: authResponse.user.toJson(),
    );
  }

  Future<AuthResponseModel?> getData() async {
    final data = await secureStorage.getAuthData();
    if (data == null) return null;

    return AuthResponseModel.fromJson(data);
  }

  Future<void> clear() async {
    await secureStorage.deleteAuthData();
  }
}
