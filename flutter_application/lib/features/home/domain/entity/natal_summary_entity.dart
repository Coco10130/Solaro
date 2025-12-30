import 'package:equatable/equatable.dart';

class NatalSummaryEntity extends Equatable {
  final String sign;
  final String element;
  final String quality;
  final String rulingPlanet;
  final String subtitle;
  final String title;

  const NatalSummaryEntity({
    required this.sign,
    required this.element,
    required this.quality,
    required this.rulingPlanet,
    required this.subtitle,
    required this.title,
  });

  @override
  List<Object?> get props => [
    sign,
    element,
    quality,
    rulingPlanet,
    sign,
    title,
  ];
}
