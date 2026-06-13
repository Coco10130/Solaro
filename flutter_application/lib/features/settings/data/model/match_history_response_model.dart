import '../../../report/data/model/compatibility_data_model.dart';
import '../../../report/data/model/saved_matches_response_model.dart';
import '../../domain/entity/match_history_response_entity.dart';

class MatchHistoryResponseModel extends MatchHistoryResponseEntity {
  const MatchHistoryResponseModel({
    required super.id,
    required super.compatibilityEntity,
    required super.isSaved,
    required super.createdAt,
    required super.personB,
  });

  factory MatchHistoryResponseModel.fromJson(Map<String, dynamic> json) {
    return MatchHistoryResponseModel(
      id: json['_id'] as String,
      compatibilityEntity: CompatibilityDataModel.fromJson(
        json['compatibility_data'] as Map<String, dynamic>,
      ),
      createdAt: json['created_at'] as String,
      isSaved: json['is_saved'] as bool,
      personB: PersonBModel.fromJson(json['personB'] as Map<String, dynamic>),
    );
  }
}
