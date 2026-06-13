import 'package:equatable/equatable.dart';

import '../../../report/domain/entity/compatibility_data_entity.dart';
import '../../../report/domain/entity/saved_matches_response_entity.dart';

class MatchHistoryResponseEntity extends Equatable {
  final String id;
  final CompatibilityDataEntity compatibilityEntity;
  final bool isSaved;
  final PersonBEntity personB;
  final String createdAt;

  const MatchHistoryResponseEntity({
    required this.id,
    required this.compatibilityEntity,
    required this.isSaved,
    required this.personB,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    compatibilityEntity,
    isSaved,
    personB,
    createdAt,
  ];
}
