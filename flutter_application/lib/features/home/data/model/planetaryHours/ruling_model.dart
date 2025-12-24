import 'package:flutter_application/features/home/domain/entities/planetaryEntities/ruling_entity.dart';

class RulingModel {
  final String title;
  final String description;

  RulingModel({required this.title, required this.description});

  factory RulingModel.fromJson(Map<String, dynamic> json) {
    return RulingModel(title: json['title'], description: json['description']);
  }

  RulingEntity toEntity() {
    return RulingEntity(title: title, description: description);
  }
}
