import 'package:equatable/equatable.dart';

class RelationshipTypeEntity extends Equatable {
  final String heading;
  final String subheading;

  const RelationshipTypeEntity({
    required this.heading,
    required this.subheading,
  });

  @override
  List<Object?> get props => [heading, subheading];
}
