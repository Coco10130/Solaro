import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class ChartPlanetEntity extends Equatable {
  final String name;
  final double longitude;

  const ChartPlanetEntity({required this.name, required this.longitude});

  // Derived — no need to pass from backend
  String get symbol => switch (name.toLowerCase()) {
    'sun' => '☉',
    'moon' => '☽',
    'mercury' => '☿',
    'venus' => '♀',
    'mars' => '♂',
    'jupiter' => '♃',
    'saturn' => '♄',
    'uranus' => '♅',
    'neptune' => '♆',
    'pluto' => '♇',
    _ => '✦',
  };

  Color get color => switch (name.toLowerCase()) {
    'sun' => const Color(0xFFFDD835),
    'moon' => const Color(0xFFB0BEC5),
    'mercury' => const Color(0xFFFFB74D),
    'venus' => const Color(0xFFE91E63),
    'mars' => const Color(0xFFEF5350),
    'jupiter' => const Color(0xFFFF8A65),
    'saturn' => const Color(0xFF78909C),
    'uranus' => const Color(0xFF4DD0E1),
    'neptune' => const Color(0xFF7986CB),
    'pluto' => const Color(0xFFAB47BC),
    _ => const Color(0xFFB0BEC5),
  };

  @override
  List<Object?> get props => [name, longitude];
}
