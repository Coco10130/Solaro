import 'dart:developer';

import 'package:flutter_application/core/network/api_client.dart';
import 'package:flutter_application/core/network/api_constants.dart';
import 'package:flutter_application/core/storage/secure_storage.dart';
import 'package:flutter_application/features/auth/data/models/token_model.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthRemoteDatasource {
  final ApiClient apiClient;
  final GoogleSignIn googleSignIn;
  AuthRemoteDatasource({required this.apiClient, required this.googleSignIn});

  Future<TokenModel> googleLogin() async {
    // Let GoogleSignInException propagate up
    final GoogleSignInAccount account = await googleSignIn.authenticate(
      scopeHint: ['email', 'profile'],
    );

    final GoogleSignInAuthentication googleAuth = account.authentication;
    final idToken = googleAuth.idToken;

    if (idToken == null) {
      throw Exception('Failed to get ID token from Google');
    }

    try {
      final response = await apiClient.post(
        ApiConstants.googleAuth,
        data: {'id_token': idToken},
      );
      return TokenModel.fromJson(response.data);
    } catch (e) {
      log('Error calling backend API: $e');
      throw Exception('Authentication failed: ${e.toString()}');
    }
  }

  Future<void> saveToken(TokenModel token) async {
    await SecureStorage.saveField('token', token.token);
  }
}
