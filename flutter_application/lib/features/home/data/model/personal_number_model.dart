import 'package:flutter_application/features/home/domain/entity/personal_number_entity.dart';

class PersonalNumberModel extends PersonalNumberEntity {
  const PersonalNumberModel({
    required super.personalNumber,
    required super.title,
    required super.summary,
  });

  factory PersonalNumberModel.fromJson(Map<String, dynamic> json) {
    return PersonalNumberModel(
      personalNumber: json['personalNumber'],
      title: json['title'],
      summary: json['summary'],
    );
  }
}
