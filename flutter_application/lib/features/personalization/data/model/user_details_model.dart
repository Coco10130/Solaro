import 'package:flutter_application/features/personalization/domain/entity/user_details_entity.dart';

class UserDetailsModel extends UserDetailsEntity {
  const UserDetailsModel({
    super.username,
    super.dateOfBirth,
    super.timeOfBirth,
    super.placeOfBirth,
    super.lon,
    super.lat,
    super.timezone,
    super.gender,
    super.goals,
    super.interests,
    super.relationshipStatus,
  });

  factory UserDetailsModel.fromEntity(UserDetailsEntity entity) {
    return UserDetailsModel(
      username: entity.username,
      dateOfBirth: entity.dateOfBirth,
      timeOfBirth: entity.timeOfBirth,
      placeOfBirth: entity.placeOfBirth,
      lon: entity.lon,
      lat: entity.lat,
      timezone: entity.timezone,
      gender: entity.gender,
      goals: entity.goals,
      interests: entity.interests,
      relationshipStatus: entity.relationshipStatus,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'goalsLists': goals,
      'interests': interests,
      'birthDate': dateOfBirth,
      'birthTime': timeOfBirth,
      'userName': username,
      'lon': lon,
      'lat': lat,
      'birthPlace': placeOfBirth,
      'gender': gender,
      'timezone': timezone,
      'relationshipStatus': relationshipStatus,
    };
  }
}
