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
  final String dms;
  final String label;

  const AscendantEntity({
    required this.sign,
    required this.dms,
    required this.label,
  });

  @override
  List<Object?> get props => [sign, dms, label];
}

class HousesEntity extends Equatable {
  final int number;
  final String roman;
  final String sign;
  final String dms;

  const HousesEntity({
    required this.number,
    required this.roman,
    required this.sign,
    required this.dms,
  });

  @override
  List<Object?> get props => [number, roman, sign, dms];
}
