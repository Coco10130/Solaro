import '../../domain/entity/ask_the_stars_response_entity.dart';

class AskTheStarsResponseModel extends AskTheStarsResponseEntity {
  const AskTheStarsResponseModel({
    required super.question,
    required super.insight,
    required super.cosmicInsight,
  });

  factory AskTheStarsResponseModel.fromJson(Map<String, dynamic> json) {
    return AskTheStarsResponseModel(
      question: json['question'],
      insight: json['insight'],
      cosmicInsight: json['cosmic_insights'],
    );
  }
}
