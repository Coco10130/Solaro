import 'package:flutter_application/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:flutter_application/features/auth/data/models/token_model.dart';
import 'package:flutter_application/features/auth/domain/entities/token_entity.dart';
import 'package:flutter_application/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource authRemoteDatasource;

  AuthRepositoryImpl({required this.authRemoteDatasource});

  @override
  Future<TokenEntity> googleLogin() async {
    final model = await authRemoteDatasource.googleLogin();
    final entity = model.toEntity();
    await authRemoteDatasource.saveToken(model);
    return entity;
  }

  @override
  Future<void> saveToken(TokenEntity token) async {
    await authRemoteDatasource.saveToken(TokenModel(token: token.token));
  }
}
