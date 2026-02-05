import 'package:equatable/equatable.dart';

class KeyInsightsEntity extends Equatable {
  final KeyInsightsDataEntity strengths;
  final KeyInsightsDataEntity challenges;

  const KeyInsightsEntity({required this.strengths, required this.challenges});

  @override
  List<Object?> get props => [strengths, challenges];
}

class KeyInsightsDataEntity extends Equatable {
  final String title;
  final List<String> bullets;

  const KeyInsightsDataEntity({required this.title, required this.bullets});

  @override
  List<Object?> get props => [title, bullets];
}
