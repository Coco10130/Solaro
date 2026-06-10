import 'package:flutter_application/features/report/domain/entity/compatibility_data_entity.dart';

class CompatibilityDataModel extends CompatibilityDataEntity {
  const CompatibilityDataModel({
    required super.summary,
    required super.keyInsights,
    required super.cosmicTips,
  });

  factory CompatibilityDataModel.fromJson(Map<String, dynamic> json) {
    return CompatibilityDataModel(
      summary: SummaryModel.fromJson(json['summary'] as Map<String, dynamic>),
      keyInsights: KeyInsightsModel.fromJson(
        json['key_insights'] as Map<String, dynamic>,
      ),
      cosmicTips: CosmicTipsModel.fromJson(
        json['cosmic_tip'] as Map<String, dynamic>,
      ),
    );
  }
}

class SummaryModel extends SummaryEntity {
  const SummaryModel({
    required super.relationshipType,
    required super.totalScore,
    required super.tagline,
    required super.matchLabel,
    required super.zodiacPairing,
  });

  factory SummaryModel.fromJson(Map<String, dynamic> json) {
    return SummaryModel(
      relationshipType: json['relationship_type'] as String,
      totalScore: json['total_score'] as int,
      tagline: json['tagline'] as String,
      matchLabel: json['match_label'] as String,
      zodiacPairing: json['zodiac_pairing'] as String,
    );
  }
}

class KeyInsightsModel extends KeyInsightsEntity {
  const KeyInsightsModel({required super.strengths, required super.challenges});

  factory KeyInsightsModel.fromJson(Map<String, dynamic> json) {
    return KeyInsightsModel(
      strengths: KeyInsightsDataModel.fromJson(
        json['strengths'] as Map<String, dynamic>,
      ),
      challenges: KeyInsightsDataModel.fromJson(
        json['challenges'] as Map<String, dynamic>,
      ),
    );
  }
}

class KeyInsightsDataModel extends KeyInsightsDataEntity {
  const KeyInsightsDataModel({required super.title, required super.bullets});

  factory KeyInsightsDataModel.fromJson(Map<String, dynamic> json) {
    return KeyInsightsDataModel(
      title: json['title'] as String,
      bullets: List<String>.from(json['bullets'] as List),
    );
  }
}

class CosmicTipsModel extends CosmicTipsEntity {
  const CosmicTipsModel({required super.text});

  factory CosmicTipsModel.fromJson(Map<String, dynamic> json) {
    return CosmicTipsModel(text: json['text'] as String);
  }
}
