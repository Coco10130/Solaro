import 'package:equatable/equatable.dart';

class CompatibilityInsightsEntity extends Equatable {
  final CompatibilityDataInsightsDataEntity bestMatch;
  final CompatibilityDataInsightsDataEntity avoid;
  final int totalMatches;

  const CompatibilityInsightsEntity({
    required this.bestMatch,
    required this.avoid,
    required this.totalMatches,
  });

  @override
  List<Object?> get props => [bestMatch, avoid, totalMatches];
}

class CompatibilityDataInsightsDataEntity extends Equatable {
  final String lifePathNumber;
  final String description;

  const CompatibilityDataInsightsDataEntity({
    required this.lifePathNumber,
    required this.description,
  });

  @override
  List<Object?> get props => [lifePathNumber, description];
}
