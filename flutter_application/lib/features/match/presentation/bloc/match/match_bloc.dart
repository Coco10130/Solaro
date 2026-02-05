import 'dart:developer';

import 'package:bloc/bloc.dart';

import 'match_event.dart';
import 'match_state.dart';

class MatchBloc extends Bloc<MatchEvent, MatchState> {
  MatchBloc() : super(const MatchState()) {
    on<MatchPartnerEvent>(_matchPartnerEvent);
  }

  Future<void> _matchPartnerEvent(
    MatchPartnerEvent event,
    Emitter<MatchState> emit,
  ) async {
    emit(state.copyWith(status: MatchStateStatus.loading));
    log("Partner details in match bloc: ${state.matchEntity?.personB.name}");
  }
}
