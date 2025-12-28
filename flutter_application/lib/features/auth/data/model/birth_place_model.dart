import 'package:flutter_application/features/auth/domain/entity/birth_place_entity.dart';

class BirthPlaceModel extends BirthPlaceEntity {
  const BirthPlaceModel({
    String? name,
    double? lat,
    double? lon,
    String? timezone,
  }) : super(
         nameOfPlace: name,
         latitude: lat,
         longitude: lon,
         localTimezone: timezone,
       );

  factory BirthPlaceModel.fromJson(Map<String, dynamic> json) {
    return BirthPlaceModel(
      name: json['name'],
      lat: (json['lat'] != null)
          ? double.tryParse(json['lat'].toString())
          : null,
      lon: (json['lon'] != null)
          ? double.tryParse(json['lon'].toString())
          : null,
      timezone: json['timezone'],
    );
  }

  factory BirthPlaceModel.fromEntity(BirthPlaceEntity entity) {
    return BirthPlaceModel(
      name: entity.nameOfPlace,
      lat: entity.latitude,
      lon: entity.longitude,
      timezone: entity.localTimezone,
    );
  }
}
