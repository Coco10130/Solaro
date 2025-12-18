import 'package:flutter_application/features/auth/domain/entities/token_entity.dart';
import 'package:flutter_application/features/auth/domain/repositories/auth_repository.dart';

class AuthUseCases {
  final AuthRepository authRepository;

  AuthUseCases({required this.authRepository});

  Future<TokenEntity> googleLogin(){
    return authRepository.googleLogin();
  }
}
