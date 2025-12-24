import 'dart:developer';

import 'package:flutter_application/core/network/api_client.dart';
import 'package:flutter_application/core/network/api_constants.dart';
import 'package:flutter_application/features/shared/data/model/auth_response_model.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthRemoteDatasource {
  final ApiClient apiClient;
  final GoogleSignIn googleSignIn;
  AuthRemoteDatasource({required this.apiClient, required this.googleSignIn});

  Future<AuthResponseModel> googleLogin() async {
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
    return AuthResponseModel.fromJson(response.data);
  }

  Future<AuthResponseModel> googleRegister() async {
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
    return AuthResponseModel.fromJson(response.data);
  }

  Future<void> logout() async {
    await googleSignIn.signOut();
  }
}
