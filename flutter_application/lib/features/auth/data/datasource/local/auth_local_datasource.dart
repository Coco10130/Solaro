import 'package:flutter_application/core/storage/secure_storage.dart';
import 'package:flutter_application/features/auth/data/model/user_model.dart';
import 'package:flutter_application/features/auth/domain/entity/user_cache_entity.dart';
import 'package:objectbox/objectbox.dart';

import '../../model/auth_session_model.dart';

class AuthLocalDatasource {
  final SecureStorage secureStorage;
  final Box<UserCacheEntity> userBox;

  AuthLocalDatasource({required this.secureStorage, required this.userBox});

  Future<void> saveTokenData(AuthSessionModel authSession) async {
    await secureStorage.saveTokenData(authSession);
  }

  Future<bool> isAuthenticated() async {
    final token = await secureStorage.getTokenData();
    return token?.accessToken?.isNotEmpty ?? false;
  }

  void saveUser(UserModel user) {
    userBox.removeAll();
    userBox.put(
      UserCacheEntity(
        userId: user.id,
        fullName: user.fullName,
        userName: user.userName,
        email: user.email,
        userImage: user.userImage,
        hasUserDetails: user.userDetails != null,
      ),
    );
  }

  UserCacheEntity? getCachedUser() => userBox.getAll().firstOrNull;

  Future<void> clearCachedUser() async {
    await secureStorage.deleteAuthData();
    userBox.removeAll();
  }
}
