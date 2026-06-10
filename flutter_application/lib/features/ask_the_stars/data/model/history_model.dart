import 'package:flutter_application/features/ask_the_stars/domain/entity/history_entity.dart';

class HistoryModel extends HistoryEntity {
  const HistoryModel({
    required super.question,
    required super.insight,
    required super.date,
    required super.createdAt,
  });

  factory HistoryModel.fromJson(Map<String, dynamic> json) {
    return HistoryModel(
      question: json['question'],
      insight: json['insight'],
      date: json['date'],
      createdAt: json['created_at'],
    );
  }
}
