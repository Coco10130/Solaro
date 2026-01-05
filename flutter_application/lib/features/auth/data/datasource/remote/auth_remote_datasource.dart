import 'package:flutter_application/config/di/di_imports.dart';
import 'package:flutter_application/features/auth/data/model/auth_session_model.dart';
import 'package:flutter_application/features/auth/data/model/user_model.dart';

import '../../../../../core/network/api_constants.dart';

class AuthRemoteDatasource {
  final ApiClient apiClient;
  final GoogleSignIn googleSignIn;

  AuthRemoteDatasource({required this.apiClient, required this.googleSignIn});

  Future<AuthSessionModel> googleLogin() async {
    final GoogleSignInAccount account = await googleSignIn.authenticate(
      scopeHint: ['email', 'profile'],
    );

    final GoogleSignInAuthentication googleAuth = account.authentication;
    final idToken = googleAuth.idToken;

    if (idToken == null) {
      throw Exception('No ID Token found');
    }

    final response = await apiClient.post(
      ApiConstants.googleAuthLogin,
      data: {'idToken': idToken},
    );
    return AuthSessionModel.fromJson(response.data);
  }

  Future<AuthSessionModel> googleRegister() async {
    final GoogleSignInAccount account = await googleSignIn.authenticate(
      scopeHint: ['email', 'profile'],
    );

    final GoogleSignInAuthentication googleAuth = account.authentication;
    final idToken = googleAuth.idToken;

    if (idToken == null) {
      throw Exception('No ID Token found');
    }

    final response = await apiClient.post(
      ApiConstants.googleAuthRegister,
      data: {'idToken': idToken},
    );
    return AuthSessionModel.fromJson(response.data);
  }

  Future<UserModel> getCurrentUserData() async {
    final response = await apiClient.get(ApiConstants.getProfile, auth: true);
    final json = response.data['data'];
    final model = UserModel.fromJson(json);
    return model;
  }

  Future<void> logout() async {
    await googleSignIn.signOut();
  }
}
