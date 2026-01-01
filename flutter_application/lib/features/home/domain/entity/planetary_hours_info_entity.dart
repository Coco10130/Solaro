import 'package:equatable/equatable.dart';

class PlanetaryHoursInfoEntity extends Equatable {
  final String planet;
  final CurrentHourDataEntity currentHourData;
  final RulingEntity ruling;
  final List<String> bestFor;
  final List<String> avoid;

  const PlanetaryHoursInfoEntity({
    required this.planet,
    required this.currentHourData,
    required this.ruling,
    required this.bestFor,
    required this.avoid,
  });

  @override
  List<Object?> get props => [
    planet,
    currentHourData,
    ruling,
    bestFor,
    avoid,
  ];
}

class CurrentHourDataEntity extends Equatable {
  final bool isCurrent;
  final String time;
  final int elapsedMinutes;
  final int remainingMinutes;
  final double progressPercent;
  final bool isDay;
  final String color1;
  final String color2;

  const CurrentHourDataEntity({
    required this.isCurrent,
    required this.time,
    required this.elapsedMinutes,
    required this.remainingMinutes,
    required this.progressPercent,
    required this.isDay,
    required this.color1,
    required this.color2,
  });

  @override
  List<Object?> get props => [
    isCurrent,
    time,
    elapsedMinutes,
    remainingMinutes,
    progressPercent,
    isDay,
    color1,
    color2,
  ];
}

class RulingEntity extends Equatable {
  final String title;
  final String description;

  const RulingEntity({required this.title, required this.description});

  @override
  List<Object?> get props => [title, description];
}
