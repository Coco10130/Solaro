import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class NatalChartEntity extends Equatable {
  final IconData icon;
  final String planet;
  final String value;
  final MaterialColor color;

  const NatalChartEntity({
    required this.icon,
    required this.planet,
    required this.value,
    required this.color,
  });

  @override
  List<Object?> get props => [icon, planet, value, color];
}
