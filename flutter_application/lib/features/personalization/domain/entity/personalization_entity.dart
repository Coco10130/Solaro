import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/personalization/presentation/bloc/navigation/navigation_state.dart';

class PersonalizationEntity extends Equatable {
  final List<String>? goals;
  final String? birthDate;
  final String? timeOfBirth;
  final String? placeOfBirth;
  final double? lon;
  final double? lat;
  final String? username;
  final String? gender;
  final String? relationshipStatus;
  final List<String>? interest;
  final String timezone;

  const PersonalizationEntity({
    this.goals,
    this.birthDate,
    this.timeOfBirth,
    this.placeOfBirth,
    this.lon,
    this.lat,
    this.username,
    this.gender,
    this.relationshipStatus,
    this.interest,
    this.timezone = 'Asia/Manila',
  });

  factory PersonalizationEntity.fromState(NavigationState state) {
    return PersonalizationEntity(
      goals: state.goals.map((e) => e.toLowerCase()).toList(),
      interest: state.interests.map((e) => e.toLowerCase()).toList(),
      birthDate: state.dateOfBirth,
      username: state.username,
      timeOfBirth: state.timeOfBirth,
      lon: state.longitude ?? 0.0,
      lat: state.latitude ?? 0.0,
      relationshipStatus: state.relationshipStatus.toLowerCase(),
      placeOfBirth: state.placeOfBirth.toLowerCase(),
      gender: state.gender.toLowerCase(),
    );
  }

  @override
  List<Object?> get props => [
    goals,
    birthDate,
    timeOfBirth,
    placeOfBirth,
    lon,
    lat,
    username,
    gender,
    relationshipStatus,
    interest,
    timezone,
  ];
}
