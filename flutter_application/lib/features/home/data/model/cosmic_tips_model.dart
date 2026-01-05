import 'package:flutter_application/features/home/domain/entities/cosmic_tips_entity.dart';

class CosmicTipsModel extends CosmicTipsEntity {
  CosmicTipsModel({
    required super.key,
    required super.title,
    required super.tip,
  });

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
}
