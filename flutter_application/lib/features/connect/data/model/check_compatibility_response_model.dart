import 'package:flutter_application/features/connect/domain/entity/check_compatibility_response_entity.dart';

class CheckCompatibilityResponseModel extends CheckCompatibilityResponseEntity {
  const CheckCompatibilityResponseModel({
    required super.compatibilityData,
    required super.personA,
    required super.personB,
    required super.cachedResultId,
  });

  factory CheckCompatibilityResponseModel.fromJson(Map<String, dynamic> json) {
    return CheckCompatibilityResponseModel(
      compatibilityData: CompatibilityDataModel.fromJson(
        json['data']['compatibility_data'],
      ),
      personA: PersonDataModel.fromJson(json['data']['personA']),
      personB: PersonDataModel.fromJson(json['data']['personB']),
      cachedResultId: json['cachedResultId'],
    );
  }
}

class CompatibilityDataModel extends CompatibilityDataEntity {
  const CompatibilityDataModel({
    required super.summary,
    required super.scores,
    required super.keyHighlights,
    required super.cosmicTip,
  });

  factory CompatibilityDataModel.fromJson(Map<String, dynamic> json) {
    return CompatibilityDataModel(
      summary: SummaryModel.fromJson(json['summary']),
      scores: ScoresModel.fromJson(json['scores']),
      keyHighlights: KeyHighlightsModel.fromJson(json['key_highlights']),
      cosmicTip: json['cosmic_tip'],
    );
  }
}

class PersonDataModel extends PersonDataEntity {
  const PersonDataModel({required super.image, required super.name});

  factory PersonDataModel.fromJson(Map<String, dynamic> json) {
    return PersonDataModel(
      name: json['name'] ?? "Guest",
      image: json['image'] ?? "Image Guest",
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
