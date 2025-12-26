// lib/core/network/api_headers.dart
import 'dart:developer';
import 'package:flutter_application/core/storage/secure_storage.dart';

class ApiHeaders {
  final SecureStorage secureStorage;

  ApiHeaders({required this.secureStorage});

  Future<Map<String, dynamic>?> getApiHeaders() async {
    final authData = await secureStorage.getAuthData();
    log('API HEADERS - Auth Data: $authData');

    final token = await secureStorage.getToken();
    log('API HEADERS - Token: $token');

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
