import '../../domain/entity/main_theme_entity.dart';

class MainThemeModel extends MainThemeEntity {
  const MainThemeModel({
    required super.title,
    required super.description,
    required super.tags,
  });

  factory MainThemeModel.fromJson(Map<String, dynamic> json) {
    return MainThemeModel(
      title: json['title'] as String,
      description: json['description'] as String,
      tags: List<String>.from(json['tags'] as List),
    );
  }
}
