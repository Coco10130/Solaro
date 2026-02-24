import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/report/domain/usecase/get_saved_matches_use_case.dart';

import 'saved_matches_event.dart';
import 'saved_matches_state.dart';

class SavedMatchesBloc extends Bloc<SavedMatchesEvent, SavedMatchesState> {
  final GetSavedMatchesUseCase getSavedMatchesUseCase;

  SavedMatchesBloc({required this.getSavedMatchesUseCase})
    : super(const SavedMatchesState()) {
    on<GetSavedMatchesEvent>(_getSavedMatchesEvent);
  }

  Future<void> _getSavedMatchesEvent(
    GetSavedMatchesEvent event,
    Emitter<SavedMatchesState> emit,
  ) async {
    emit(state.copyWith(status: SavedMatchesStateStatus.loading));
    final result = await getSavedMatchesUseCase.call();

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: SavedMatchesStateStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (matches) => emit(
        state.copyWith(
          status: SavedMatchesStateStatus.success,
          matches: matches,
        ),
      ),
    );
  }
}
