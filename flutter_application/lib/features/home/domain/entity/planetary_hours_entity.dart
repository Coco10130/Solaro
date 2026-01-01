import 'package:equatable/equatable.dart';

class PlanetaryHoursEntity extends Equatable {
  final String color1;
  final String color2;
  final double percentage;
  final String planet;
  final bool? isCurrent;
  final String time;

  const PlanetaryHoursEntity({
    required this.color1,
    required this.color2,
    required this.percentage,
    required this.planet,
    required this.isCurrent,
    required this.time,
  });

  @override
  List<Object?> get props => [
    color1,
    color2,
    percentage,
    planet,
    isCurrent,
    time,
  ];
}
