import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  static const _secureStorage = FlutterSecureStorage();
  static const _prefix = 'auth_';

  Future<void> saveField(String key, String value) async {
    await _secureStorage.write(key: '$_prefix$key', value: value);
  }

  Future<String?> getField(String key) async {
    return await _secureStorage.read(key: '$_prefix$key');
  }

  Future<void> deleteField(String key) async {
    await _secureStorage.delete(key: '$_prefix$key');
  }

  /// 🔐 Save auth data
  Future<void> saveAuthData({
    required String token,
    required Map<String, dynamic> userJson,
  }) async {
    await Future.wait([
      saveField('token', token),
      saveField('user', jsonEncode(userJson)),
    ]);
  }

  /// 🔐 Read auth data
  Future<Map<String, dynamic>?> getAuthData() async {
    final token = await getField('token');
    final userJson = await getField('user');

    if (token == null || userJson == null) return null;

    return {'token': token, 'user': jsonDecode(userJson)};
  }

  Future<void> deleteAuthData() async {
    await Future.wait([deleteField('token'), deleteField('user')]);
  }
}
