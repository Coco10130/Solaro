import 'package:flutter_application/features/match/domain/entity/compatibility_data_entity.dart';

import 'key_insights_model.dart';

class CompatibilityDataModel extends CompatibilityDataEntity {
  const CompatibilityDataModel({
    required super.summary,
    required super.keyInsights,
    required super.cosmicTip,
  });

  factory CompatibilityDataModel.fromJson(Map<String, dynamic> json) {
    return CompatibilityDataModel(
      summary: SummaryModel.fromJson(json['summary']),
      keyInsights: KeyInsightsModel.fromJson(json['key_insights']),
      cosmicTip: CosmicTipModel.fromJson(json['cosmic_tip']),
    );
  }
}

class SummaryModel extends SummaryEntity {
  const SummaryModel({
    required super.relationshipType,
    required super.zodiacPairing,
    required super.totalScore,
    required super.tagline,
    required super.matchLabel,
  });

  factory SummaryModel.fromJson(Map<String, dynamic> json) {
    return SummaryModel(
      relationshipType: json['relationship_type'] as String,
      zodiacPairing: json['zodiac_pairing'] as String,
      totalScore: json['total_score'] as int,
      tagline: json['tagline'] as String,
      matchLabel: json['match_label'] as String,
    );
  }
}

class CosmicTipModel extends CosmicTipEntity {
  const CosmicTipModel({required super.text});

  factory CosmicTipModel.fromJson(Map<String, dynamic> json) {
    return CosmicTipModel(text: json['text'] as String);
  }
}
