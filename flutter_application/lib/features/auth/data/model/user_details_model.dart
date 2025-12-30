// ignore_for_file: non_constant_identifier_names, use_super_parameters

import 'package:flutter_application/features/auth/data/model/birth_place_model.dart';
import 'package:flutter_application/features/auth/domain/entity/user_details_entity.dart';

class UserDetailsModel extends UserDetailsEntity {
  const UserDetailsModel({
    String? user_id,
    String? birth_date,
    String? gender,
    String? relationship_status,
    String? contact,
    String? zodiac_sign,
    BirthPlaceModel? birth_place,
  }) : super(
         userId: user_id,
         birthDate: birth_date,
         gender: gender,
         relationshipStatus: relationship_status,
         contactNumber: contact,
         zodiacSign: zodiac_sign,
         birthPlace: birth_place,
       );

  factory UserDetailsModel.fromJson(Map<String, dynamic> json) {
    return UserDetailsModel(
      user_id: json['user_id'],
      birth_date: json['birth_date'],
      gender: json['gender'],
      relationship_status: json['relationship_status'],
      contact: json['contact'],
      zodiac_sign: json['zodiac_sign'],
      birth_place: json['birth_place'] != null
          ? BirthPlaceModel.fromJson(json['birth_place'])
          : null,
    );
  }
}
