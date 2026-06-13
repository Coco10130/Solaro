import 'dart:async';

import 'package:bloc/bloc.dart';

import '../../../domain/usecase/get_match_history_use_case.dart';
import 'match_history_event.dart';
import 'match_history_state.dart';

class MatchHistoryBloc extends Bloc<MatchHistoryEvent, MatchHistoryState> {
  final GetMatchHistoryUseCase getMatchHistoryUseCase;

  MatchHistoryBloc({required this.getMatchHistoryUseCase})
    : super(const MatchHistoryState()) {
    on<GetMatchHistoryEvent>(_getMatchHistoryEvent);
  }

  FutureOr<void> _getMatchHistoryEvent(
    GetMatchHistoryEvent event,
    Emitter<MatchHistoryState> emit,
  ) async {
    emit(state.copyWith(status: MatchHistoryStateStatus.loading));
    try {
      final result = await getMatchHistoryUseCase.call();
      result.fold(
        (failure) => emit(
          state.copyWith(
            status: MatchHistoryStateStatus.failure,
            errorMessage: failure.message,
          ),
        ),
        (matchHistoryResponseEntity) => emit(
          state.copyWith(
            status: MatchHistoryStateStatus.success,
            matchHistoryResponseEntity: matchHistoryResponseEntity,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: MatchHistoryStateStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
