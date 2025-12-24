import 'package:flutter_application/features/home/domain/entities/elemental_balance_entity.dart';

class ElementalInsightEntity {
  final String insight;
  final List<ElementalBalanceEntity> elements;
  final List<String> tips;

  ElementalInsightEntity({
    required this.insight,
    required this.elements,
    required this.tips,
  });

  factory ElementalInsightEntity.fallback() {
    return ElementalInsightEntity(
      insight: 'Calculating your elemental balance...',
      elements: List.generate(4, (_) => ElementalBalanceEntity.fallback()),
      tips: [],
    );
  }
}
