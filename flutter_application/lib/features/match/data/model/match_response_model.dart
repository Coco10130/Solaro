import 'package:flutter_application/features/match/domain/entity/match_response_entity.dart';

import 'compatibility_data_model.dart';

class MatchResponseModel extends MatchResponseEntity {
  const MatchResponseModel({
    required super.id,
    required super.compatibilityData,
    required super.personA,
    required super.personB,
  });

  factory MatchResponseModel.fromJson(Map<String, dynamic> json) {
    return MatchResponseModel(
      id: json['_id'] as String,
      compatibilityData: CompatibilityDataModel.fromJson(
        json['compatibility_data'],
      ),
      personA: PersonModel.fromJson(json['personA']),
      personB: PersonModel.fromJson(json['personB']),
    );
  }
}

class PersonModel extends PersonEntity {
  const PersonModel({required super.name, required super.image});

  factory PersonModel.fromJson(Map<String, dynamic> json) {
    return PersonModel(
      name: json['name'] as String,
      image: json['image'] as String,
    );
  }
}
