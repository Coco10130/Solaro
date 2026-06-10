import 'package:flutter_application/features/auth/domain/entity/auth_session_entity.dart';

class AuthSessionModel extends AuthSessionEntity {
  const AuthSessionModel({String? token}) : super(accessToken: token);

  factory AuthSessionModel.fromJson(Map<String, dynamic> json) {
    return AuthSessionModel(token: json['token']);
  }

  factory AuthSessionModel.fromEntity(AuthSessionEntity entity) {
    return AuthSessionModel(token: entity.accessToken);
  }
}
