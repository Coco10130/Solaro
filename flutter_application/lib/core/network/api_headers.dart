import 'package:flutter_application/core/storage/secure_storage.dart';

class ApiHeaders {
  final SecureStorage secureStorage;

  ApiHeaders({required this.secureStorage});

  Future<Map<String, dynamic>> getApiHeaders() async {
    final token = await secureStorage.getField('token');
    if (token == null || token.isEmpty) {
      throw Exception('No token found');
    }
    return {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    };
  }

  /// Use for public/unauthenticated requests
  static Map<String, dynamic> getPublicHeaders() {
    return {'Accept': 'application/json'};
  }
}
