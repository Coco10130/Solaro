import 'package:flutter_application/features/home/data/model/elemental_balance_model.dart';
import 'package:flutter_application/features/home/domain/entity/elemental_insight_entity.dart';

class ElementalInsightModel extends ElementalInsightEntity {
  ElementalInsightModel({
    required super.insight,
    required super.elements,
    required super.tips,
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
}
