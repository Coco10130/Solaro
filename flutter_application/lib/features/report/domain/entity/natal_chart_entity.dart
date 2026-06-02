import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class NatalChartEntity extends Equatable {
  final List<ChartPlanetEntity> chartPlanet;
  final List<HouseCuspEntity> houseCusp;

  const NatalChartEntity({required this.chartPlanet, required this.houseCusp});

  @override
  List<Object?> get props => [chartPlanet, houseCusp];
}

class ChartPlanetEntity extends Equatable {
  final double degree;
  final String dms;
  final double longitude;
  final String name;
  final String sign;

  const ChartPlanetEntity({
    required this.degree,
    required this.dms,
    required this.longitude,
    required this.name,
    required this.sign,
  });

  @override
  List<Object?> get props => [degree, dms, longitude, name, sign];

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
}

class HouseCuspEntity extends Equatable {
  final double degree;
  final String dms;
  final int house;
  final double longitude;
  final String sign;

  const HouseCuspEntity({
    required this.degree,
    required this.dms,
    required this.house,
    required this.longitude,
    required this.sign,
  });

  @override
  List<Object?> get props => [degree, dms, house, longitude, sign];
}
