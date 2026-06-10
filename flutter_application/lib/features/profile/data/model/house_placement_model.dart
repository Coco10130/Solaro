import 'package:flutter_application/features/profile/domain/entity/house_placement_entity.dart';

class HousePlacementModel extends HousePlacementEntity {
  const HousePlacementModel({
    required super.number,
    required super.roman,
    required super.name,
    required super.theme,
    required super.sign,
    required super.planets,
  });

  factory HousePlacementModel.fromJson(Map<String, dynamic> json) {
    return HousePlacementModel(
      number: json['number'] as int,
      roman: json['roman'] as String,
      name: json['name'] as String,
      theme: json['theme'] as String,
      sign: json['sign'] as String,
      planets: List<String>.from(json['planets'] as List),
    );
  }
}
