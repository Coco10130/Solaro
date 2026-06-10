import 'package:equatable/equatable.dart';

import 'compatibility_data_entity.dart';

class SavedMatchesResponseEntity extends Equatable {
  final String id;
  final String userId;
  final CompatibilityDataEntity compatibilityData;
  final PersonBEntity personB;
  final String createdAt;

  const SavedMatchesResponseEntity({
    required this.id,
    required this.userId,
    required this.compatibilityData,
    required this.personB,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    userId,
    compatibilityData,
    personB,
    createdAt,
  ];
}

class PersonBEntity extends Equatable {
  final String name;
  final String image;

  const PersonBEntity({required this.name, required this.image});

  @override
  List<Object?> get props => [name, image];
}
