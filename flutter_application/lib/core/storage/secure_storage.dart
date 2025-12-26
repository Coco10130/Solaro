import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  static const _secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );
  static const _prefix = 'auth_';

  Future<void> saveField(String key, String value) async {
    await _secureStorage.write(key: '$_prefix$key', value: value);
  }

  Future<String?> getField(String key) async {
    final value = await _secureStorage.read(key: '$_prefix$key');
    return value;
  }

  Future<void> deleteField(String key) async {
    await _secureStorage.delete(key: '$_prefix$key');
  }

  Future<void> saveAuthData({
    required String token,
    required Map<String, dynamic> userJson,
  }) async {
    await saveField('token', token);
    await saveField('user', jsonEncode(userJson));
  }

  Future<Map<String, dynamic>?> getAuthData() async {
    final token = await getField('token');
    final userJson = await getField('user');

    if (token == null || userJson == null) {
      return null;
    }

    return {'token': token, 'user': jsonDecode(userJson)};
  }

  Future<String?> getToken() async {
    return await _secureStorage.read(key: '${_prefix}token');
  }

  Future<void> deleteAuthData() async {
    await Future.wait([deleteField('token'), deleteField('user')]);
  }
}
