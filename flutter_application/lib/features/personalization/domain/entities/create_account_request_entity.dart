import 'package:flutter_application/features/personalization/presentation/bloc/personalization/personalization_bloc.dart';

class CreateAccountRequestEntity {
  final List<String> goalsLists;
  final List<String> interests;
  final String birthDate;
  final String birthTime;
  final String timezone;
  final double lon;
  final double lat;
  final String birthPlace;
  final String relationshipStatus;
  final String gender;
  final String userName;
  final String contact;
  final String zodiacSign;

  CreateAccountRequestEntity({
    required this.goalsLists,
    required this.interests,
    required this.birthDate,
    required this.birthTime,
    required this.timezone,
    required this.userName,
    required this.lon,
    required this.lat,
    required this.birthPlace,
    required this.relationshipStatus,
    required this.gender,
    required this.contact,
    required this.zodiacSign,
  });

  factory CreateAccountRequestEntity.fromState(PersonalizationState state) {
    return CreateAccountRequestEntity(
      goalsLists: state.selectedGoals.map((e) => e.toLowerCase()).toList(),
      interests: state.selectedInterest.map((e) => e.toLowerCase()).toList(),
      birthDate: state.dateOfBirth,
      userName: state.username,
      birthTime: state.timeOfBirth,
      timezone: state.timezone,
      lon: state.longitude ?? 0.0,
      lat: state.latitude ?? 0.0,
      relationshipStatus: state.selectedRelationshipStatus.toLowerCase(),
      birthPlace: state.placeOfBirth.toLowerCase(),
      gender: state.selectedGender.toLowerCase(),
      contact: '',
      zodiacSign: '',
    );
  }
}
