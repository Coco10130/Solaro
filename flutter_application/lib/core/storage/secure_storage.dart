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

  Future<void> saveAuthData({required String token}) async {
    log('SECURE_STORAGE: saveAuthData starting');
    await saveField('token', token);
    log('SECURE_STORAGE: saveAuthData completed');
  }

  Future<Map<String, dynamic>?> getAuthData() async {
    log('SECURE_STORAGE: getAuthData called');
    final token = await getField('token');

    if (token == null) {
      log('SECURE_STORAGE: getAuthData returning null');
      return null;
    }

    log('SECURE_STORAGE: getAuthData returning data');
    return {'token': token};
  }

  Future<String?> getToken() async {
    return await _secureStorage.read(key: '${_prefix}token');
  }

  Future<void> deleteAuthData() async {
    await Future.wait([deleteField('token')]);
  }
}
