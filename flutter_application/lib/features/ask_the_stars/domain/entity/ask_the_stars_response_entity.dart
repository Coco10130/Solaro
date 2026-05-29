import 'package:equatable/equatable.dart';

class AskTheStarsResponseEntity extends Equatable {
  final String? question;
  final String? insight;
  final String? cosmicInsight;

  const AskTheStarsResponseEntity({
    required this.question,
    required this.insight,
    required this.cosmicInsight,
  });

  @override
  List<Object?> get props => [question, insight, cosmicInsight];
}
