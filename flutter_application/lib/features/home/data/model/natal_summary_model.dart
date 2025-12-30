import 'package:flutter_application/features/home/domain/entity/natal_summary_entity.dart';

class NatalSummaryModel extends NatalSummaryEntity {
  const NatalSummaryModel({
    required super.sign,
    required super.element,
    required super.quality,
    required super.rulingPlanet,
    required super.subtitle,
    required super.title,
  });

  factory NatalSummaryModel.fromJson(Map<String, dynamic> json) {
    return NatalSummaryModel(
      sign: json['sign'],
      element: json['element'],
      quality: json['quality'],
      rulingPlanet: json['ruling_planet'],
      subtitle: json['subtitle'],
      title: json['title'],
    );
  }
}
