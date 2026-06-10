import 'package:equatable/equatable.dart';

import '../../presentation/bloc/personalization/personalization_state.dart';

class UserDetailsEntity extends Equatable {
  final String? username;
  final String? dateOfBirth;
  final String? timeOfBirth;
  final String? placeOfBirth;
  final double? lon;
  final double? lat;
  final String? timezone;
  final String? gender;
  final List<String>? goals;
  final List<String>? interests;
  final String? relationshipStatus;

  const UserDetailsEntity({
    this.username,
    this.dateOfBirth,
    this.timeOfBirth,
    this.placeOfBirth,
    this.lon,
    this.lat,
    this.timezone = 'Asia/Manila',
    this.gender,
    this.goals,
    this.interests,
    this.relationshipStatus = 'single',
  });

  factory UserDetailsEntity.fromState(PersonalizationState state) {
    return UserDetailsEntity(
      username: state.username,
      dateOfBirth: state.dateOfBirth,
      timeOfBirth: state.timeOfBirth,
      placeOfBirth: state.placeOfBirth,
      lon: state.lon,
      lat: state.lat,
      gender: state.gender,
      goals: state.goals.map((e) => e.toLowerCase()).toList(),
      interests: state.interests.map((e) => e.toLowerCase()).toList(),
    );
  }

  @override
  List<Object?> get props => [
    username,
    dateOfBirth,
    timeOfBirth,
    placeOfBirth,
    lon,
    lat,
    timezone,
    gender,
    goals,
    interests,
    relationshipStatus,
  ];
}
