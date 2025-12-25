import 'package:flutter_application/features/auth/domain/entities/user_entities.dart';

class AuthResponseEntity {
  final String token;
  final UserEntities user;

  AuthResponseEntity({required this.token, required this.user});
}
