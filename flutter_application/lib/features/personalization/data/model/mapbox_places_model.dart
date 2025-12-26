import 'package:flutter_application/features/personalization/domain/entities/mapbox_places_entity.dart';

class MapboxPlacesModel {
  final String name;
  final String place_name;
  final double latitude;
  final double longitude;
  final String timezone;

  MapboxPlacesModel({
    required this.name,
    required this.place_name,
    required this.latitude,
    required this.longitude,
    required this.timezone,
  });

  factory MapboxPlacesModel.fromJson(Map<String, dynamic> json) {
    return MapboxPlacesModel(
      name: json['name'] ?? '',
      place_name: json['place_name'],
      longitude: (json['lon'] as num).toDouble(),
      latitude: (json['lat'] as num).toDouble(),
      timezone: json['timezone'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'place_name': place_name,
      'longitude': longitude,
      'latitude': latitude,
      'timezone': timezone,
    };
  }

  MapboxPlacesEntity toEntity() {
    return MapboxPlacesEntity(
      name: name,
      address: place_name,
      latitude: latitude,
      longitude: longitude,
      timezone: timezone,
    );
  }
}
