import 'dart:developer';

import 'package:flutter_application/features/personalization/domain/entities/mapbox_places_entity.dart';

class MapboxPlacesModel {
  final String? mapbox_id;
  final String name;
  final String address;
  final double? latitude;
  final double? longitude;

  MapboxPlacesModel({
    required this.mapbox_id,
    required this.name,
    required this.address,
    this.latitude,
    this.longitude,
  });

  factory MapboxPlacesModel.fromJson(Map<String, dynamic> json) {
    log('Full JSON: $json');
    final coordinates = json['geometry']?['coordinates'] as List?;
    log(('Coordinates: $coordinates'));
    return MapboxPlacesModel(
      mapbox_id: json['mapbox_id'],
      name: json['name'] ?? '',
      address: json['place_formatted'] ?? json['full_address'] ?? '',
      longitude: coordinates != null && coordinates.isNotEmpty
          ? (coordinates[0] as num?)?.toDouble()
          : null,
      latitude: coordinates != null && coordinates.length > 1
          ? (coordinates[1] as num?)?.toDouble()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'mapbox_id': mapbox_id,
      'name': name,
      'address': address,
      'geometry': {
        'coordinates': [longitude, latitude],
      },
    };
  }

  MapboxPlacesEntity toEntity() {
    return MapboxPlacesEntity(
      id: mapbox_id ?? "",
      name: name,
      address: address,
      latitude: latitude,
      longitude: longitude,
    );
  }
}
