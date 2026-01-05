import 'package:flutter_application/features/connect/domain/entity/check_compatibility_response_entity.dart';

class CheckCompatibilityResponseModel extends CheckCompatibilityResponseEntity {
  CheckCompatibilityResponseModel({
    required super.summary,
    required super.scores,
    required super.keyHighlights,
    required super.cosmicTip,
    required super.cachedResultId,
  });

  factory CheckCompatibilityResponseModel.fromJson(Map<String, dynamic> json) {
    return CheckCompatibilityResponseModel(
      summary: SummaryModel.fromJson(json['data']['summary']),
      scores: ScoresModel.fromJson(json['data']['scores']),
      keyHighlights: KeyHighlightsModel.fromJson(
        json['data']['key_highlights'],
      ),
      cosmicTip: json['data']['cosmic_tip'],
      cachedResultId: json['cachedResultId'],
    );
  }
}

class SummaryModel extends SummaryEntity {
  const SummaryModel({
    required super.zodiacPairing,
    required super.totalScore,
    required super.tagline,
    required super.matchLabel,
  });

  factory SummaryModel.fromJson(Map<String, dynamic> json) {
    return SummaryModel(
      zodiacPairing: json['zodiac_pairing'],
      totalScore: json['total_score'],
      tagline: json['tagline'],
      matchLabel: json['match_label'],
    );
  }
}

class ScoreDetailModel extends ScoreDetailEntity {
  const ScoreDetailModel({required super.value, required super.description});

  factory ScoreDetailModel.fromJson(Map<String, dynamic> json) {
    return ScoreDetailModel(
      value: json['value'],
      description: json['description'],
    );
  }
}

class ScoresModel extends ScoresEntity {
  const ScoresModel({
    required super.loveEmotional,
    required super.communication,
    required super.chemistry,
    required super.longTerm,
  });

  factory ScoresModel.fromJson(Map<String, dynamic> json) {
    return ScoresModel(
      loveEmotional: ScoreDetailModel.fromJson(json['love_emotional']),
      communication: ScoreDetailModel.fromJson(json['communication']),
      chemistry: ScoreDetailModel.fromJson(json['chemistry']),
      longTerm: ScoreDetailModel.fromJson(json['long_term']),
    );
  }
}

class KeyHighlightsModel extends KeyHighlightsEntity {
  const KeyHighlightsModel({
    required super.strengths,
    required super.challenges,
  });

  factory KeyHighlightsModel.fromJson(Map<String, dynamic> json) {
    return KeyHighlightsModel(
      strengths: List<String>.from(json['strengths']),
      challenges: List<String>.from(json['challenges']),
    );
  }
}
