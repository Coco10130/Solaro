import 'package:bloc/bloc.dart';

import 'match_event.dart';
import 'match_state.dart';

class MatchBloc extends Bloc<MatchEvent, MatchState> {
  MatchBloc() : super(const MatchState()) {
    on<MatchStartEvent>(_matchStartEvent);
  }

  Future<void> _matchStartEvent(
    MatchStartEvent event,
    Emitter<MatchState> emit,
  ) async {
    emit(state.copyWith(status: MatchStateStatus.loading));
    try {
      await Future.delayed(const Duration(seconds: 2));
      emit(state.copyWith(status: MatchStateStatus.success));
    } catch (e) {
      emit(
        state.copyWith(
          status: MatchStateStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
