import 'package:flutter_application/features/auth/data/model/user_model.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../../../core/network/api_client.dart';
import '../../../../../core/network/api_constants.dart';
import '../../model/auth_session_model.dart';

class AuthRemoteDatasource {
  final ApiClient apiClient;
  final GoogleSignIn googleSignIn;

  AuthRemoteDatasource({required this.apiClient, required this.googleSignIn});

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

  Future<void> register() async {}

  Future<void> logout() async {
    await googleSignIn.signOut();
  }

  Future<UserModel> getCurrentUser() async {
    final response = await apiClient.get(
      ApiConstants.getCurrentUser,
      auth: true,
    );
    return UserModel.fromJson(response.data['data']);
  }
}
