import 'package:flutter_application/features/auth/domain/entities/auth_response_entity.dart';

class AuthResponseModel {
  final String token;

  AuthResponseModel({required this.token});

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(token: json['token']);
  }

  Map<String, dynamic> toJson() {
    return {'token': token};
  }

  AuthResponseEntity toEntity() {
    return AuthResponseEntity(token: token);
  }
}
