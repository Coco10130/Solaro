// ignore_for_file: use_super_parameters

import 'package:flutter_application/features/personalization/domain/entity/personalization_entity.dart';

class PersonalizationModel extends PersonalizationEntity {
  const PersonalizationModel({
    List<String>? goalsLists,
    String? birthDate,
    String? birthTime,
    String? birthPlace,
    double? lon,
    double? lat,
    String? userName,
    String? relationshipStatus,
    List<String>? interests,
    String? gender,
  }) : super(
         goals: goalsLists,
         birthDate: birthDate,
         timeOfBirth: birthTime,
         placeOfBirth: birthPlace,
         lon: lon,
         lat: lat,
         username: userName,
         relationshipStatus: relationshipStatus,
         interest: interests,
         gender: gender,
       );

  factory PersonalizationModel.fromJson(Map<String, dynamic> json) {
    return PersonalizationModel(
      goalsLists: json['goalsLists'],
      birthDate: json['birthData'],
      birthTime: json['birthTime'],
      birthPlace: json['birthPlace'],
      lon: json['lon'],
      lat: json['lat'],
      userName: json['userName'],
      relationshipStatus: json['relationshipStatus'],
      interests: json['interests'],
      gender: json['gender'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'goalsLists': goals,
      'interests': interest,
      'birthDate': birthDate,
      'birthTime': timeOfBirth,
      'relationshipStatus': relationshipStatus,
      'userName': username,
      'lon': lon,
      'lat': lat,
      'birthPlace': placeOfBirth,
      'gender': gender,
      'timezone': timezone,
    };
  }

  factory PersonalizationModel.fromEntity(PersonalizationEntity entity) {
    return PersonalizationModel(
      goalsLists: entity.goals,
      interests: entity.interest,
      birthDate: entity.birthDate,
      birthTime: entity.timeOfBirth,
      birthPlace: entity.placeOfBirth,
      lon: entity.lon,
      lat: entity.lat,
      userName: entity.username,
      relationshipStatus: entity.relationshipStatus,
      gender: entity.gender,
    );
  }
}
