import 'package:equatable/equatable.dart';

enum DeepDiveType { career, karmic, health }

class DeepDivesEntity extends Equatable {
  final String heading;
  final String description;
  final String price;
  final DeepDiveType type;

  const DeepDivesEntity({
    required this.heading,
    required this.description,
    required this.price,
    required this.type,
  });

  @override
  List<Object?> get props => [heading, description, price];
}
