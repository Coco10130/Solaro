import 'package:flutter_application/features/personalization/domain/entities/create_account_request_entity.dart';

class CreateAccountRequestModel extends CreateAccountRequestEntity{
  CreateAccountRequestModel({
    required super.goalsLists,
    required super.interests,
    required super.birthDate,
    required super.birthTime,
    required super.timezone,
    required super.lon,
    required super.lat,
    required super.birthPlace,
    required super.gender,
    required super.contact,
    required super.zodiacSign,
    required super.relationshipStatus,
  });

  factory CreateAccountRequestModel.fromEntity(
    CreateAccountRequestEntity entity,
  ) {
    return CreateAccountRequestModel(
      goalsLists: entity.goalsLists,
      interests: entity.interests,
      birthDate: entity.birthDate,
      birthTime: entity.birthTime,
      timezone: entity.timezone,
      lon: entity.lon,
      lat: entity.lat,
      birthPlace: entity.birthPlace,
      gender: entity.gender,
      contact: entity.contact,
      zodiacSign: entity.zodiacSign,
      relationshipStatus: entity.relationshipStatus,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'goalsLists': goalsLists,
      'interests': interests,
      'birthDate': birthDate,
      'birthTime': birthTime,
      'timezone': timezone,
      'lon': lon,
      'lat': lat,
      'birthPlace': birthPlace,
      'gender': gender,
      'contact': contact,
      'zodiacSign': zodiacSign,
      'relationship_status': relationshipStatus,
    };
  }
}
