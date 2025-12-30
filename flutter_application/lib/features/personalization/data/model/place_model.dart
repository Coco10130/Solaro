// ignore_for_file: use_super_parameters

import 'package:flutter_application/features/personalization/domain/entity/place_entity.dart';

class PlaceModel extends PlaceEntity {
  const PlaceModel({
    required super.name,
    required super.address,
    required super.latitude,
    required super.longitude,
    required super.timezone,
  });

  factory PlaceModel.fromJson(Map<String, dynamic> json) {
    return PlaceModel(
      name: json['name']?.toString() ?? '',
      address: json['place_name']?.toString() ?? '',
      timezone: json['timezone']?.toString() ?? '',
      latitude: (json['lat'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['lon'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
