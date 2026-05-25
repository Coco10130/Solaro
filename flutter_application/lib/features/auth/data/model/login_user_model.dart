import 'package:flutter_application/features/auth/domain/entity/login_user_entity.dart';

class LoginUserModel extends LoginUserEntity {
  const LoginUserModel({required super.email, required super.password});

  factory LoginUserModel.fromEntity(LoginUserEntity entity) {
    return LoginUserModel(email: entity.email, password: entity.password);
  }
}
