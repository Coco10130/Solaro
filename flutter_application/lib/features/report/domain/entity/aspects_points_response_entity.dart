import 'package:equatable/equatable.dart';

class AspectsPointsResponseEntity extends Equatable {
  final List<AspectsEntity> aspects;
  final List<CalculatedPointsEntity> calculatedPoints;

  const AspectsPointsResponseEntity({
    required this.aspects,
    required this.calculatedPoints,
  });

  @override
  List<Object?> get props => [aspects, calculatedPoints];
}

class AspectsEntity extends Equatable {
  final String aspect;
  final List<String> between;
  final String description;
  final double orb;
  final String orbDisplay;
  final String type;

  const AspectsEntity({
    required this.aspect,
    required this.between,
    required this.description,
    required this.orb,
    required this.orbDisplay,
    required this.type,
  });

  @override
  List<Object?> get props => [
    aspect,
    between,
    description,
    orb,
    orbDisplay,
    type,
  ];
}

class CalculatedPointsEntity extends Equatable {
  final double degree;
  final String label;
  final String point;
  final String sign;

  const CalculatedPointsEntity({
    required this.degree,
    required this.label,
    required this.point,
    required this.sign,
  });

  @override
  List<Object?> get props => [degree, label, point, sign];
}
