import 'package:flutter_application/features/home/domain/entities/elemental_balance_entity.dart';

class ElementalInsightEntity {
  final String insight;
  final List<ElementalBalanceEntity> elements;

  ElementalInsightEntity({required this.insight, required this.elements});

  factory ElementalInsightEntity.fallback() {
    return ElementalInsightEntity(
      insight: 'Calculating your elemental balance...',
      elements: List.generate(4, (_) => ElementalBalanceEntity.fallback()),
    );
  }
}
