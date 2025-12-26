import 'package:flutter_application/features/home/domain/entities/cosmic_tips_entity.dart';

class CosmicTipsModel {
  final String key;
  final String title;
  final String tip;

  CosmicTipsModel({required this.key, required this.title, required this.tip});

  factory CosmicTipsModel.fromJson(Map<String, dynamic> json) {
    return CosmicTipsModel(
      key: json['key'],
      title: json['title'],
      tip: json['tip'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'key': key, 'title': title, 'tip': tip};
  }

  CosmicTipsEntity toEntity() {
    return CosmicTipsEntity(key: key, title: title, tip: tip);
  }
}
