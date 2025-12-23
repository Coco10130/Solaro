import 'package:flutter_application/features/home/domain/entities/natal_summary_entity.dart';

class NatalSummaryModel {
  final String sign;
  final String element;
  final String quality;
  final String ruling_planet;
  final String subtitle;
  final String title;

  NatalSummaryModel({
    required this.sign,
    required this.element,
    required this.quality,
    required this.ruling_planet,
    required this.subtitle,
    required this.title,
  });

  factory NatalSummaryModel.fromJson(Map<String, dynamic> json) {
    return NatalSummaryModel(
      sign: json['sign'],
      element: json['element'],
      quality: json['quality'],
      ruling_planet: json['ruling_planet'],
      subtitle: json['subtitle'],
      title: json['title'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sign': sign,
      'element': element,
      'quality': quality,
      'ruling_planet': ruling_planet,
      'subtitle': subtitle,
      'title': title,
    };
  }

  NatalSummaryEntity toEntity() {
    return NatalSummaryEntity(
      sign: sign,
      element: element,
      quality: quality,
      rulingPlanet: ruling_planet,
      subtitle: subtitle,
      title: title,
    );
  }
}
