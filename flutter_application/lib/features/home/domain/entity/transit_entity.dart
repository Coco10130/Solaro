import 'package:equatable/equatable.dart';

class TransitEntity extends Equatable {
  final String aspect;
  final String description;
  final String natalPlanet;
  final double orb;
  final String orbDisplay;
  final String transitPlanet;
  final String type;

  const TransitEntity({
    required this.aspect,
    required this.description,
    required this.natalPlanet,
    required this.orb,
    required this.orbDisplay,
    required this.transitPlanet,
    required this.type,
  });

  @override
  List<Object?> get props => [
    aspect,
    description,
    natalPlanet,
    orb,
    orbDisplay,
    transitPlanet,
    type,
  ];
}
