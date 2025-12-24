import 'package:flutter_application/features/shared/domain/entities/user_entities.dart';

class UserDataModel {
  final String id;
  final String user_name;
  final String user_image;
  final String full_name;
  final String email;
  // final bool status;

  UserDataModel({
    required this.id,
    required this.user_name,
    required this.user_image,
    required this.full_name,
    required this.email,
    // required this.status,
  });

  factory UserDataModel.fromJson(Map<String, dynamic> json) {
    return UserDataModel(
      id: json['_id']?.toString() ?? json['id']?.toString() ?? '',
      user_name: json['user_name'] ?? '',
      user_image: json['user_image'] ?? '',
      full_name: json['full_name'] ?? '',
      email: json['email'] ?? '',
      // status: json['status'] ?? '',
    );
  }

  factory UserDataModel.fromEntity(UserEntities entity) {
    return UserDataModel(
      id: entity.id,
      user_name: entity.userName,
      full_name: entity.fullName,
      user_image: entity.userImage,
      email: entity.email,
      // status: entity.status
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_name': user_name,
      'user_image': user_image,
      'full_name': full_name,
      'email': email,
    };
  }

  UserEntities toEntity() {
    return UserEntities(
      id: id,
      userName: user_name,
      userImage: user_image,
      fullName: full_name,
      email: email,
      // status: status
    );
  }
}
