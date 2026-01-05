import 'package:flutter_application/features/personalization/domain/entities/places_entity.dart';

class PlacesModel extends PlacesEntity {
  const PlacesModel({
    required super.name,
    required super.address,
    required super.timezone,
    required super.latitude,
    required super.longitude,
  });

  factory PlacesModel.fromJson(Map<String, dynamic> json) {
    return PlacesModel(
      name: json['name']?.toString() ?? '',
      address: json['place_name']?.toString() ?? '',
      timezone: json['timezone']?.toString() ?? '',
      latitude: (json['lat'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['lon'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
