import 'package:equatable/equatable.dart';

class NatalPlanetDetailsEntity extends Equatable {
  final String? planet;
  final String? role;
  final String? sign;
  final double? degree;
  final String? dms;
  final String? element;
  final String? quality;
  final int? house;
  final bool? isRetrograde;
  final InterpretationsEntity interpretations;

  const NatalPlanetDetailsEntity({
    required this.planet,
    required this.role,
    required this.sign,
    required this.degree,
    required this.dms,
    required this.element,
    required this.quality,
    required this.house,
    required this.isRetrograde,
    required this.interpretations,
  });

  @override
  List<Object?> get props => [
    planet,
    role,
    sign,
    degree,
    dms,
    element,
    quality,
    house,
    isRetrograde,
    interpretations,
  ];
}

class InterpretationsEntity extends Equatable {
  final String? planetMeaning;
  final String? inSign;
  final String? inHouse;

  const InterpretationsEntity({
    required this.planetMeaning,
    required this.inSign,
    required this.inHouse,
  });

  @override
  List<Object?> get props => [planetMeaning, inSign, inHouse];
}

String houseName(int house) {
  return switch (house) {
    1 => 'Self & Identity',
    2 => 'Values & Money',
    3 => 'Communication',
    4 => 'Home & Family',
    5 => 'Creativity & Joy',
    6 => 'Health & Routine',
    7 => 'Partnerships',
    8 => 'Transformation',
    9 => 'Philosophy & Travel',
    10 => 'Career & Reputation',
    11 => 'Friends & Community',
    12 => 'Spirituality & Hidden',
    _ => 'Life Experience',
  };
}
