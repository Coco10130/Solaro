import 'package:flutter_application/features/shared/data/model/user_data_model.dart';
import 'package:flutter_application/features/shared/domain/entities/auth_response_entity.dart';

class AuthResponseModel {
  final String token;
  final UserDataModel user;

  AuthResponseModel({required this.token, required this.user});

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      token: json['token'],
      user: UserDataModel.fromJson(json['user']),
    );
  }

  Map<String, dynamic> toJson() {
    return {'token': token, 'user': user.toJson()};
  }

  AuthResponseEntity toEntity() {
    return AuthResponseEntity(token: token, user: user.toEntity());
  }
}
