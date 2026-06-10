import 'package:equatable/equatable.dart';

class HistoryEntity extends Equatable {
  final String? question;
  final String? insight;
  final String? date;
  final String? createdAt;

  const HistoryEntity({
    required this.question,
    required this.insight,
    required this.date,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [question, insight, date, createdAt];
}
