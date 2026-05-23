import 'dart:ui';

import 'package:equatable/equatable.dart';

class ChartPlanetEntity extends Equatable {
  final String symbol;
  final String name;
  final double longitude;
  final Color color;

  const ChartPlanetEntity({
    required this.symbol,
    required this.name,
    required this.longitude,
    required this.color,
  });

  @override
  List<Object?> get props => [symbol, name, longitude, color];
}
