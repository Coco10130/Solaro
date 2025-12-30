// ignore_for_file: non_constant_identifier_names
import 'package:flutter_application/features/auth/data/model/user_details_model.dart';
import 'package:flutter_application/features/auth/domain/entity/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    String? id,
    String? user_name,
    String? user_image,
    String? full_name,
    String? email,
    UserDetailsModel? user_details,
  }) : super(
         userId: id,
         userName: user_name,
         userImage: user_image,
         fullName: full_name,
         userEmail: email,
         userDetails: user_details,
       );

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final userDetails = json['user_details'] != null
        ? UserDetailsModel.fromJson(json['user_details'])
        : null;
    return UserModel(
      id: json['_id']?.toString() ?? json['id']?.toString() ?? '',
      user_name: json['user_name'],
      user_image: json['user_image'],
      full_name: json['full_name'],
      email: json['email'],
      user_details: userDetails,
    );
  }
}
