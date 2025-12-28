import 'package:flutter_application/features/auth/data/model/auth_session_model.dart';
import 'package:objectbox/objectbox.dart';

import '../../../../../core/storage/secure_storage.dart';
import '../../model/user_model.dart';
import '../../model/user_object_box.dart';

class AuthLocalDatasource {
  final SecureStorage secureStorage;
  final Box<UserObjectBox> userBox;

  AuthLocalDatasource({required this.secureStorage, required this.userBox});

  Future<void> saveTokenData(AuthSessionModel authSession) async {
    await secureStorage.saveTokenData(authSession);
  }

  Future<void> cacheCurrentUserData(UserModel user) async {
    userBox.removeAll();
    userBox.put(UserObjectBox.fromModel(user));
  }

  Future<UserModel?> getCachedCurrentUserData() async {
    final cached = userBox.getAll();
    if (cached.isEmpty) return null;
    return cached.first.toModel();
  }

  Future<void> clearCachedUser() async {
    await secureStorage.deleteAuthData();
    userBox.removeAll();
  }
}
