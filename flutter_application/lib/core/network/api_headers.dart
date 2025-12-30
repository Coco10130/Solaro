import 'dart:developer';

import 'package:flutter_application/core/storage/secure_storage.dart';

class ApiHeaders {
  final SecureStorage secureStorage;

  ApiHeaders({required this.secureStorage});

  Future<Map<String, dynamic>?> getApiHeaders() async {
    final authData = await secureStorage.getTokenData();
    final accessToken = authData?.accessToken;

    if (accessToken == null || accessToken.isEmpty) {
      return null;
    }

    return {
      'Authorization': 'Bearer $accessToken',
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    };
  }

  static Map<String, dynamic> getPublicHeaders() {
    return {'Accept': 'application/json'};
  }
}
