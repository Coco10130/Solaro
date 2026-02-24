import 'package:flutter_application/features/report/domain/entity/saved_matches_response_entity.dart';

import 'compatibility_data_model.dart';

class SavedMatchesResponseModel extends SavedMatchesResponseEntity {
  const SavedMatchesResponseModel({
    required super.id,
    required super.userId,
    required super.compatibilityData,
    required super.personB,
    required super.createdAt,
  });

  factory SavedMatchesResponseModel.fromJson(Map<String, dynamic> json) {
    return SavedMatchesResponseModel(
      id: json['_id'] as String,
      userId: json['user_id'] as String,
      compatibilityData: CompatibilityDataModel.fromJson(
        json['compatibility_data'] as Map<String, dynamic>,
      ),
      personB: PersonBModel.fromJson(json['personB'] as Map<String, dynamic>),
      createdAt: json['created_at'] as String,
    );
  }
}

class PersonBModel extends PersonBEntity {
  const PersonBModel({required super.name, required super.image});

  factory PersonBModel.fromJson(Map<String, dynamic> json) {
    return PersonBModel(
      name: json['name'] as String,
      image: json['image'] as String,
    );
  }
}
