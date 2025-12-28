// ignore_for_file: non_constant_identifier_names

import 'package:flutter_application/features/auth/domain/entity/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    String? id,
    String? user_name,
    String? user_image,
    String? full_name,
    String? email,
  }) : super(
         userId: id,
         userName: user_name,
         userImage: user_image,
         fullName: full_name,
         userEmail: email,
       );

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id']?.toString() ?? json['id']?.toString() ?? '',
      user_name: json['user_name'],
      user_image: json['user_image'],
      full_name: json['full_name'],
      email: json['email'],
    );
  }

  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      id: entity.userId,
      user_name: entity.userName,
      user_image: entity.userImage,
      full_name: entity.fullName,
      email: entity.userEmail,
    );
  }
}
