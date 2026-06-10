import 'package:flutter_application/features/match/domain/entity/match_entity.dart';

abstract class MatchEvent {}

class MatchPartnerEvent extends MatchEvent {
  final MatchEntity matchEntity;

  MatchPartnerEvent({required this.matchEntity});
}

class SaveMatchEvent extends MatchEvent {
  final String id;

  SaveMatchEvent({required this.id});
}
