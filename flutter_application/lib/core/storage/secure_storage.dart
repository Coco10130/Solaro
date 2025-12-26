// lib/core/storage/secure_storage.dart
import 'dart:convert';
import 'dart:developer';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  static const _secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );
  static const _prefix = 'auth_';

  Future<void> saveField(String key, String value) async {
    log('SECURE_STORAGE: Writing $_prefix$key');
    await _secureStorage.write(key: '$_prefix$key', value: value);

    // Verify write
    final saved = await _secureStorage.read(key: '$_prefix$key');
    log('SECURE_STORAGE: Verified $_prefix$key exists: ${saved != null}');
  }

  Future<String?> getField(String key) async {
    final value = await _secureStorage.read(key: '$_prefix$key');
    log(
      'SECURE_STORAGE: Read $_prefix$key = ${value != null ? "exists" : "null"}',
    );
    return value;
  }

  Future<void> deleteField(String key) async {
    await _secureStorage.delete(key: '$_prefix$key');
  }

  Future<void> saveAuthData({
    required String token,
    required Map<String, dynamic> userJson,
  }) async {
    log('SECURE_STORAGE: saveAuthData starting');
    // Save sequentially instead of parallel
    await saveField('token', token);
    await saveField('user', jsonEncode(userJson));
    log('SECURE_STORAGE: saveAuthData completed');
  }

  Future<Map<String, dynamic>?> getAuthData() async {
    log('SECURE_STORAGE: getAuthData called');
    final token = await getField('token');
    final userJson = await getField('user');

    if (token == null || userJson == null) {
      log('SECURE_STORAGE: getAuthData returning null');
      return null;
    }

    log('SECURE_STORAGE: getAuthData returning data');
    return {'token': token, 'user': jsonDecode(userJson)};
  }

  Future<String?> getToken() async {
    return await _secureStorage.read(key: '${_prefix}token');
  }

  Future<void> deleteAuthData() async {
    await Future.wait([deleteField('token'), deleteField('user')]);
  }
}
