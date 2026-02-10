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
    emit(state.copyWith(status: MatchStateStatus.loading, progress: 0.0));

    emit(state.copyWith(progress: 0.2));
    await Future.delayed(const Duration(milliseconds: 500));

    emit(state.copyWith(progress: 0.4));
    await Future.delayed(const Duration(milliseconds: 500));

    emit(state.copyWith(progress: 0.6));
    await Future.delayed(const Duration(milliseconds: 500));

    emit(state.copyWith(progress: 0.75));

    final result = await postMatchUseCase.call(params: event.matchEntity);

    await result.fold(
      (failure) async {
        emit(
          state.copyWith(
            status: MatchStateStatus.failure,
            errorMessage: failure.message,
          ),
        );
      },
      (matchResponseEntity) async {
        emit(state.copyWith(progress: 0.8));
        await Future.delayed(const Duration(milliseconds: 500));

        emit(state.copyWith(progress: 0.95));
        await Future.delayed(const Duration(milliseconds: 300));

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
