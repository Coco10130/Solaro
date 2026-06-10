import 'package:equatable/equatable.dart';

class ChallengeEntity extends Equatable {
  final String title;
  final String severity;
  final String description;
  final String advice;
  final int focusLevel;

  const ChallengeEntity({
    required this.title,
    required this.severity,
    required this.description,
    required this.advice,
    required this.focusLevel,
  });

  @override
  List<Object?> get props => [title, severity, description, advice, focusLevel];
}
