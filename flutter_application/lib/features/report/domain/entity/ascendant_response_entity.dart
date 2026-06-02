import 'package:equatable/equatable.dart';

class AscendantResponseEntity extends Equatable {
  final AscendantEntity ascendant;
  final List<HousesEntity> houses;

  const AscendantResponseEntity({
    required this.ascendant,
    required this.houses,
  });

  @override
  List<Object?> get props => [ascendant, houses];
}

class AscendantEntity extends Equatable {
  final String sign;
  final String ascendantDegree;
  final String label;

  const AscendantEntity({
    required this.sign,
    required this.ascendantDegree,
    required this.label,
  });

  @override
  List<Object?> get props => [sign, ascendantDegree, label];
}

class HousesEntity extends Equatable {
  final int number;
  final String roman;
  final String sign;
  final String ascendantDegree;

  const HousesEntity({
    required this.number,
    required this.roman,
    required this.sign,
    required this.ascendantDegree,
  });

  @override
  List<Object?> get props => [number, roman, sign, ascendantDegree];
}
