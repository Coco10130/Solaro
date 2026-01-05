import 'package:equatable/equatable.dart';

class PersonEntity extends Equatable {
  final String? name;
  final String? dateOfBirth;
  final String? timeOfBirth;
  final String? place;
  final double? longitude;
  final double? latitude;
  final String? timezone;

  const PersonEntity({
    this.name,
    this.dateOfBirth,
    this.timeOfBirth,
    this.place,
    this.longitude,
    this.latitude,
    this.timezone,
  });

  PersonEntity copyWith({
    String? name,
    String? dateOfBirth,
    String? timeOfBirth,
    String? place,
    double? longitude,
    double? latitude,
    String? timezone,
  }) {
    return PersonEntity(
      name: name ?? this.name,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      timeOfBirth: timeOfBirth ?? this.timeOfBirth,
      place: place ?? this.place,
      longitude: longitude ?? this.longitude,
      latitude: latitude ?? this.latitude,
      timezone: timezone ?? this.timezone,
    );
  }

  @override
  List<Object?> get props => [
    name,
    dateOfBirth,
    timeOfBirth,
    place,
    longitude,
    latitude,
    timezone,
  ];
}
