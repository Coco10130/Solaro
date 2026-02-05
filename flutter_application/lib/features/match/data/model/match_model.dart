import 'package:flutter_application/features/match/domain/entity/match_entity.dart';

import 'partner_details_model.dart';

class MatchModel extends MatchEntity {
  const MatchModel({
    required super.personB,
    required super.relationshipType,
    required super.personBImage,
  });

  factory MatchModel.fromJson(Map<String, dynamic> json) {
    return MatchModel(
      personB: PartnerDetailsModel.fromJson(
        json['personB'] as Map<String, dynamic>,
      ),
      relationshipType: json['relationshipType'] as String,
      personBImage: json['personBImage'] as String,
    );
  }

  factory MatchModel.fromEntity(MatchEntity entity) {
    return MatchModel(
      personB: PartnerDetailsModel.fromEntity(entity.personB),
      relationshipType: entity.relationshipType,
      personBImage: entity.personBImage,
    );
  }
}
