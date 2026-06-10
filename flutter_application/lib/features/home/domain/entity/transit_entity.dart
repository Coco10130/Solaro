import 'package:equatable/equatable.dart';

class TransitEntity extends Equatable {
  final String title;
  final String category;
  final String theme;
  final String meaning;
  final String guidance;
  final String watchOutFor;
  final String bestUse;
  final TransitTimingEntity timing;
  final TransitIntensityEntity intensity;
  final TransitAstrologyDetailsEntity astrologyDetails;

  const TransitEntity({
    required this.title,
    required this.category,
    required this.theme,
    required this.meaning,
    required this.guidance,
    required this.watchOutFor,
    required this.bestUse,
    required this.timing,
    required this.intensity,
    required this.astrologyDetails,
  });

  @override
  List<Object?> get props => [
    title,
    category,
    theme,
    meaning,
    guidance,
    watchOutFor,
    bestUse,
    timing,
    intensity,
    astrologyDetails,
  ];
}

class TransitTimingEntity extends Equatable {
  final String date;
  final bool isToday;
  final String label;
  final String time;

  const TransitTimingEntity({
    required this.date,
    required this.isToday,
    required this.label,
    required this.time,
  });

  @override
  List<Object?> get props => [date, isToday, label, time];
}

class TransitIntensityEntity extends Equatable {
  final String level;
  final double orb;
  final String orbDisplay;

  const TransitIntensityEntity({
    required this.level,
    required this.orb,
    required this.orbDisplay,
  });

  @override
  List<Object?> get props => [level, orb, orbDisplay];
}

class TransitAstrologyDetailsEntity extends Equatable {
  final String aspect;
  final String natalPlanet;
  final String transitPlanet;

  const TransitAstrologyDetailsEntity({
    required this.aspect,
    required this.natalPlanet,
    required this.transitPlanet,
  });

  @override
  List<Object?> get props => [aspect, natalPlanet, transitPlanet];
}
