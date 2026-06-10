import 'package:flutter_application/features/auth/data/model/login_user_model.dart';
import 'package:flutter_application/features/auth/data/model/user_model.dart';
import 'package:flutter_application/features/auth/data/model/verify_otp_model.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../../../../../core/network/api_client.dart';
import '../../../../../core/network/api_constants.dart';
import '../../model/auth_session_model.dart';
import '../../model/register_user_model.dart';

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

  Future<AuthSessionModel> appleRegister() async {
    final credential = await SignInWithApple.getAppleIDCredential(
      scopes: [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ],
    );

    final idToken = credential.identityToken;
    if (idToken == null) throw Exception('No identity token found');

    final response = await apiClient.post(
      ApiConstants.appleRegister,
      data: {
        'idToken': idToken,
        'fullName': credential.givenName != null
            ? '${credential.givenName} ${credential.familyName ?? ''}'.trim()
            : null,
      },
    );
    return AuthSessionModel.fromJson(response.data);
  }

  Future<void> register(RegisterModel registerModel) async {
    final response = await apiClient.post(
      ApiConstants.register,
      data: {
        'fullName': registerModel.fullName,
        'email': registerModel.email,
        'password': registerModel.password,
        'confirmPassword': registerModel.confirmPassword,
      },
    );
    return response.data;
  }

  Future<AuthSessionModel> login(LoginUserModel loginUserModel) async {
    final response = await apiClient.post(
      ApiConstants.login,
      data: {
        'email': loginUserModel.email,
        'password': loginUserModel.password,
      },
    );
    return AuthSessionModel.fromJson(response.data);
  }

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

  Future<String> sendOtp(String email) async {
    final response = await apiClient.post(
      ApiConstants.sendOtp,
      data: {"email": email},
    );
    return response.data['hash'];
  }

  Future<void> verifyOtp(VerifyOtpModel verifyOtpModel) async {
    final response = await apiClient.post(
      ApiConstants.verifyOtp,
      data: {
        "email": verifyOtpModel.email,
        "otp": verifyOtpModel.otp,
        "hash": verifyOtpModel.hash,
      },
    );
    return response.data;
  }
}
