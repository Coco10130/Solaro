import 'package:flutter_application/features/auth/domain/entities/token_entity.dart';

abstract class AuthRepository {
  Future<TokenEntity> googleLogin();
  Future<void> saveToken(TokenEntity token);
}
