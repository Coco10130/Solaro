import 'package:flutter_application/features/home/data/model/elemental_balance_model.dart';
import 'package:flutter_application/features/home/domain/entities/elemental_insight_entity.dart';

class ElementalInsightModel {
  final String insight;
  final List<ElementalBalanceModel> elements;
  final List<String> tips;

  ElementalInsightModel({
    required this.insight,
    required this.elements,
    required this.tips,
  });

  factory ElementalInsightModel.fromJson(Map<String, dynamic> json) {
    return ElementalInsightModel(
      insight: json['insight'],
      elements: (json['elements'] as List)
          .map((e) => ElementalBalanceModel.fromJson(e))
          .toList(),
      tips: (json['tips'] as List).map((e) => e.toString()).toList(),
    );
  }

  ElementalInsightEntity toEntity() {
    return ElementalInsightEntity(
      insight: insight,
      elements: elements.map((e) => e.toEntity()).toList(),
      tips: tips,
    );
  }
}
