import 'package:flutter/material.dart';

class ElementalBalanceData {
  final String element;
  final double percent;
  final Color color;

  ElementalBalanceData({
    required this.element,
    required this.percent,
    required this.color,
  });
}

final List<ElementalBalanceData> elementalBalanceList = [
  ElementalBalanceData(
    element: 'Fire',
    percent: 0.95,
    color: Color(0xFFF04444),
  ),
  ElementalBalanceData(
    element: 'Earth',
    percent: 0.85,
    color: Color(0xFF16A24B),
  ),
  ElementalBalanceData(
    element: 'Air',
    percent: 0.75,
    color: Color(0xFF5FA7FB),
  ),
  ElementalBalanceData(
    element: 'Water',
    percent: 0.60,
    color: Color(0xFF6366F1),
  ),
];
