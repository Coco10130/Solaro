import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class ElementalBalanceEntity extends Equatable {
  final String element;
  final IconData icon;
  final String percentage;
  final MaterialColor color;

  const ElementalBalanceEntity({
    required this.element,
    required this.icon,
    required this.percentage,
    required this.color,
  });

  @override
  List<Object?> get props => [element, icon, percentage, color];
}
