import 'package:flutter_application/features/home/domain/entity/transit_entity.dart';

class TransitModel extends TransitEntity {
  const TransitModel({
    required super.aspect,
    required super.description,
    required super.natalPlanet,
    required super.orb,
    required super.orbDisplay,
    required super.transitPlanet,
    required super.type,
  });

  factory TransitModel.fromJson(Map<String, dynamic> json) {
    return TransitModel(
      aspect: json['aspect'],
      description: json['description'],
      natalPlanet: json['natal_planet'],
      orb: (json['orb'] as num).toDouble(),
      orbDisplay: json['orb_display'],
      transitPlanet: json['transit_planet'],
      type: json['type'],
    );
  }
}
