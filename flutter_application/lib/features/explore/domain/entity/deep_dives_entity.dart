import 'package:equatable/equatable.dart';

class DeepDivesEntity extends Equatable {
  final String heading;
  final String description;
  final String price;

  const DeepDivesEntity({
    required this.heading,
    required this.description,
    required this.price,
  });

  @override
  List<Object?> get props => [heading, description, price];
}
