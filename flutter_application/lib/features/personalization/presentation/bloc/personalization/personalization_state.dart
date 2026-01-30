import 'package:equatable/equatable.dart';

enum PersonalizationStateStatus { initial, loading, success, failure }

class PersonalizationState extends Equatable {
  final PersonalizationStateStatus? status;
  final String? errorMessage;
  final String? username;
  final String? dateOfBirth;
  final String? timeOfBirth;
  final String? placeOfBirth;
  final double? lon;
  final double? lat;
  final String? gender;

  const PersonalizationState({
    this.status,
    this.errorMessage,
    this.username,
    this.dateOfBirth,
    this.timeOfBirth,
    this.placeOfBirth,
    this.lon,
    this.lat,
    this.gender,
  });

  PersonalizationState copyWith({
    PersonalizationStateStatus? status,
    String? errorMessage,
    String? username,
    String? dateOfBirth,
    String? timeOfBirth,
    String? placeOfBirth,
    double? lon,
    double? lat,
    String? gender,
  }) {
    return PersonalizationState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      username: username ?? this.username,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      timeOfBirth: timeOfBirth ?? this.timeOfBirth,
      placeOfBirth: placeOfBirth ?? this.placeOfBirth,
      lon: lon ?? this.lon,
      lat: lat ?? this.lat,
      gender: gender ?? this.gender,
    );
  }

  @override
  List<Object?> get props => [
    status,
    errorMessage,
    username,
    dateOfBirth,
    timeOfBirth,
    placeOfBirth,
    lon,
    lat,
    gender,
  ];
}
