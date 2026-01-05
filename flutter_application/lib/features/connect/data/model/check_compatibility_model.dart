import 'package:flutter_application/features/connect/data/model/person_model.dart';
import 'package:flutter_application/features/connect/domain/entity/check_compatibility_entity.dart';

class CheckCompatibilityModel extends CheckCompatibilityEntity {
  const CheckCompatibilityModel({
    required super.personA,
    required super.personB,
    required super.personAImage,
    required super.personBImage,
  });

  factory CheckCompatibilityModel.fromJson(Map<String, dynamic> json) {
    return CheckCompatibilityModel(
      personA: PersonModel.fromJson(json['personA']),
      personB: PersonModel.fromJson(json['personB']),
      personAImage: json['personAImage'],
      personBImage: json['personBImage'],
    );
  }

  factory CheckCompatibilityModel.fromEntity(CheckCompatibilityEntity entity) {
    return CheckCompatibilityModel(
      personA: PersonModel.fromEntity(entity.personA),
      personB: PersonModel.fromEntity(entity.personB),
      personAImage: entity.personAImage,
      personBImage: entity.personBImage,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'personA': (personA as PersonModel?)?.toJson(),
      'personB': (personB as PersonModel?)?.toJson(),
      'personAImage': personAImage,
      'personBImage': personBImage,
    };
  }
}
