import 'package:equatable/equatable.dart';

class MainThemeEntity extends Equatable {
  final String title;
  final String description;
  final List<String> tags;

  const MainThemeEntity({
    required this.title,
    required this.description,
    required this.tags,
  });

  @override
  List<Object?> get props => [title, description, tags];
}
