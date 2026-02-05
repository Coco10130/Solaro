import 'package:flutter_application/features/match/domain/entity/compatibility_data_entity.dart';

import 'key_insights_model.dart';
import 'scores_model.dart';

class CompatibilityDataModel extends CompatibilityDataEntity {
  const CompatibilityDataModel({
    required super.summary,
    required super.mainSection,
    required super.keyInsights,
    required super.cosmicTip,
    required super.unlockFullPotential,
    required super.scores,
  });

  factory CompatibilityDataModel.fromJson(Map<String, dynamic> json) {
    return CompatibilityDataModel(
      summary: SummaryModel.fromJson(json['summary']),
      mainSection: MainSectionModel.fromJson(json['main_section']),
      keyInsights: KeyInsightsModel.fromJson(json['key_insights']),
      cosmicTip: TextDataModel.fromJson(json['cosmic_tip']),
      unlockFullPotential: TextDataModel.fromJson(
        json['unlock_full_potential'] as Map<String, dynamic>,
      ),
      scores: ScoresModel.fromJson(json['scores'] as Map<String, dynamic>),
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

class MainSectionModel extends MainSectionEntity {
  const MainSectionModel({required super.title, required super.description});

  factory MainSectionModel.fromJson(Map<String, dynamic> json) {
    return MainSectionModel(
      title: json['title'] as String,
      description: json['description'] as String,
    );
  }
}

class TextDataModel extends TextDataEntity {
  const TextDataModel({required super.text});

  factory TextDataModel.fromJson(Map<String, dynamic> json) {
    return TextDataModel(text: json['text'] as String);
  }
}
