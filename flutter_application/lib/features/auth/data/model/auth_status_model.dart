import 'package:flutter_application/features/auth/domain/entity/auth_status_entity.dart';

class AuthStatusModel extends AuthStatusEntity {
  const AuthStatusModel({
    required super.isAuthenticated,
    required super.hasUserData,
  });
}
