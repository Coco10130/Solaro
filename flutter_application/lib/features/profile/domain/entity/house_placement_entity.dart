import 'package:equatable/equatable.dart';

class HousePlacementEntity extends Equatable {
  final int houseNumber;
  final String sign;
  final List<String> planets;
  final String status;

  const HousePlacementEntity({
    required this.houseNumber,
    required this.sign,
    required this.planets,
    required this.status,
  });

  @override
  List<Object?> get props => [houseNumber, sign, planets, status];
}
