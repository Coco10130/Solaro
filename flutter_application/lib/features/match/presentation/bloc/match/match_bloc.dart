import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/match/domain/usecase/post_match_use_case.dart';
import 'package:flutter_application/features/match/domain/usecase/save_match_use_case.dart';

import 'match_event.dart';
import 'match_state.dart';

class MatchBloc extends Bloc<MatchEvent, MatchState> {
  final PostMatchUseCase postMatchUseCase;
  final SaveMatchUseCase saveMatchUseCase;

  MatchBloc({required this.postMatchUseCase, required this.saveMatchUseCase})
    : super(const MatchState()) {
    on<MatchPartnerEvent>(_matchPartnerEvent);
    on<SaveMatchEvent>(_saveMatchEvent);
  }

  Future<void> _matchPartnerEvent(
    MatchPartnerEvent event,
    Emitter<MatchState> emit,
  ) async {
    emit(state.copyWith(status: MatchStateStatus.loading));
    await Future.delayed(const Duration(seconds: 10)); 
    final result = await postMatchUseCase.call(params: event.matchEntity);

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: MatchStateStatus.failure,
            errorMessage: failure.message,
          ),
        );
      },
      (matchResponseEntity) {
        emit(
          state.copyWith(
            status: MatchStateStatus.success,
            matchResponseEntity: matchResponseEntity,
          ),
        );
      },
    );
  }

  Future<void> _saveMatchEvent(
    SaveMatchEvent event,
    Emitter<MatchState> emit,
  ) async {
    emit(state.copyWith(status: MatchStateStatus.loading));

    final result = await saveMatchUseCase.call(params: event.id);

    await result.fold(
      (failure) async {
        emit(
          state.copyWith(
            status: MatchStateStatus.failure,
            errorMessage: failure.message,
          ),
        );
      },
      (_) async {
        emit(state.copyWith(status: MatchStateStatus.success));
      },
    );
  }
}
