import 'package:flutter_application/features/connect/domain/entity/person_entity.dart';

class PersonModel extends PersonEntity {
  const PersonModel({
    required super.name,
    required super.dateOfBirth,
    required super.timeOfBirth,
    required super.longitude,
    required super.latitude,
    required super.timezone,
  });

  factory PersonModel.fromJson(Map<String, dynamic> json) {
    return PersonModel(
      name: json['name'],
      dateOfBirth: json['birthDay'],
      timeOfBirth: json['birthTime'],
      longitude: json['lon'],
      latitude: json['lat'],
      timezone: json['timezone'],
    );
  }

  factory PersonModel.fromEntity(PersonEntity entity) {
    return PersonModel(
      name: entity.name,
      dateOfBirth: entity.dateOfBirth,
      timeOfBirth: entity.timeOfBirth,
      longitude: entity.longitude,
      latitude: entity.latitude,
      timezone: entity.timezone,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'birthDay': dateOfBirth,
      'birthTime': timeOfBirth,
      'lon': longitude,
      'lat': latitude,
      'timezone': timezone,
    };
  }
}
