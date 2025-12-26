import 'package:flutter_application/core/storage/secure_storage.dart';

class ApiHeaders {
  final SecureStorage secureStorage;

  ApiHeaders({required this.secureStorage});

  Future<Map<String, dynamic>?> getApiHeaders() async {

    final token = await secureStorage.getToken();

    if (token == null || token.isEmpty) {
      return null;
    }
    return {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    };
  }

  static Map<String, dynamic> getPublicHeaders() {
    return {'Accept': 'application/json'};
  }
}
