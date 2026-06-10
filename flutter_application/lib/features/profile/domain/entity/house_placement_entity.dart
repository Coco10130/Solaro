import 'package:equatable/equatable.dart';

class HousePlacementEntity extends Equatable {
  final int number;
  final String roman;
  final String name;
  final String theme;
  final String sign;
  final List<String> planets;

  const HousePlacementEntity({
    required this.number,
    required this.roman,
    required this.name,
    required this.theme,
    required this.sign,
    required this.planets,
  });

  @override
  List<Object?> get props => [number, roman, name, theme, sign, planets];
}
