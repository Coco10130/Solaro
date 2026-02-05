import 'package:equatable/equatable.dart';

class ScoresEntity extends Equatable {
  final ScoresDataEntity chemistry;
  final ScoresDataEntity communication;
  final ScoresDataEntity longTerm;
  final ScoresDataEntity loveEmotional;
  final ScoresDataEntity total;

  const ScoresEntity({
    required this.chemistry,
    required this.communication,
    required this.longTerm,
    required this.loveEmotional,
    required this.total,
  });

  @override
  List<Object?> get props => [
    chemistry,
    communication,
    longTerm,
    loveEmotional,
    total,
  ];
}

class ScoresDataEntity extends Equatable {
  final int value;
  final String description;

  const ScoresDataEntity({required this.value, required this.description});

  @override
  List<Object?> get props => [value, description];
}
