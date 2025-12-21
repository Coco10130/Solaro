import 'package:flutter/services.dart';

class ElementalBalanceEntity {
  final String element;
  final Color color;
  final int percent;

  ElementalBalanceEntity({
    required this.element,
    required this.color,
    required this.percent,
  });

  factory ElementalBalanceEntity.fallback() {
    return ElementalBalanceEntity(
      element: "Loading",
      color: const Color(0xFFE5E7EB),
      percent: 0,
    );
  }
}
