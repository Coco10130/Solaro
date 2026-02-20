import 'package:flutter_application/features/auth/domain/entity/auth_session_entity.dart';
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

  // ==================== TOKEN ==================== //
  Future<void> saveTokenData(AuthSessionEntity authSession) async {
    await saveField('accessToken', authSession.accessToken ?? '');
  }

  Future<AuthSessionEntity?> getTokenData() async {
    final accessToken = await getField('accessToken');
    return AuthSessionEntity(accessToken: accessToken);
  }

  Future<String?> getToken() async {
    return await _secureStorage.read(key: '${_prefix}token');
  }

  Future<void> deleteAuthData() async {
    await Future.wait([deleteField('accessToken')]);
  }

  // ==================== THEME ==================== //
  Future<void> saveTheme(String theme) async {
    await saveField('theme', theme);
  }

  Future<String?> getTheme() async {
    return await getField('theme');
  }
}
