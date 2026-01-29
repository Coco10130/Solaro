import 'package:equatable/equatable.dart';

class PlanetPositionEntity extends Equatable {
  final String planet;
  final String keyword;
  final String sign;
  final String degree;

  const PlanetPositionEntity({
    required this.planet,
    required this.keyword,
    required this.sign,
    required this.degree,
  });

  @override
  List<Object?> get props => [planet, keyword, sign, degree];
}
