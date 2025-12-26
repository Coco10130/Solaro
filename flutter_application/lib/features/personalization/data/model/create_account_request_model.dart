import 'package:flutter_application/features/personalization/domain/entities/create_account_request_entity.dart';

class CreateAccountRequestModel {
  final List<String> goalsLists;
  final List<String> interests;
  final String birthDate;
  final String birthTime;
  final String timezone;
  final double lon;
  final double lat;
  final String birthPlace;
  final String gender;
  final String userName;
  final String contact;
  final String relationshipStatus;
  final String zodiacSign;

  CreateAccountRequestModel({
    required this.goalsLists,
    required this.interests,
    required this.relationshipStatus,
    required this.birthDate,
    required this.birthTime,
    required this.timezone,
    required this.userName,
    required this.lon,
    required this.lat,
    required this.birthPlace,
    required this.gender,
    required this.contact,
    required this.zodiacSign,
  });

  factory CreateAccountRequestModel.fromEntity(
    CreateAccountRequestEntity entity,
  ) {
    return CreateAccountRequestModel(
      goalsLists: entity.goalsLists,
      interests: entity.interests,
      userName: entity.userName,
      birthDate: entity.birthDate,
      birthTime: entity.birthTime,
      relationshipStatus: entity.relationshipStatus,
      timezone: entity.timezone,
      lon: entity.lon,
      lat: entity.lat,
      birthPlace: entity.birthPlace,
      gender: entity.gender,
      contact: entity.contact,
      zodiacSign: entity.zodiacSign,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'goalsLists': goalsLists,
      'interests': interests,
      'birthDate': birthDate,
      'birthTime': birthTime,
      'relationshipStatus': relationshipStatus,
      'timezone': timezone,
      'userName': userName,
      'lon': lon,
      'lat': lat,
      'birthPlace': birthPlace,
      'gender': gender,
      'contact': contact,
      'zodiacSign': zodiacSign,
      'relationship_status': relationshipStatus,
    };
  }

  CreateAccountRequestEntity toEntity() {
    return CreateAccountRequestEntity(
      goalsLists: goalsLists,
      interests: interests,
      birthDate: birthDate,
      relationshipStatus: relationshipStatus,
      birthTime: birthTime,
      timezone: timezone,
      userName: userName,
      lon: lon,
      lat: lat,
      birthPlace: birthPlace,
      gender: gender,
      contact: contact,
      zodiacSign: zodiacSign,
    );
  }
}
