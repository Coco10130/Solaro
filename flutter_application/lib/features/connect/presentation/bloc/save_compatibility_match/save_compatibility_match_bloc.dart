import 'package:flutter_application/config/router/router_imports.dart';
import 'package:flutter_application/features/connect/domain/usecase/save_compatibility_match_use_case.dart';
import 'package:flutter_application/features/connect/presentation/bloc/save_compatibility_match/save_compatibility_match_event.dart';
import 'package:flutter_application/features/connect/presentation/bloc/save_compatibility_match/save_compatibility_match_state.dart';

class SaveCompatibilityMatchBloc
    extends Bloc<SaveCompatibilityMatchEvent, SaveCompatibilityMatchState> {
  final SaveCompatibilityMatchUseCase saveCompatibilityMatchUseCase;
  SaveCompatibilityMatchBloc({required this.saveCompatibilityMatchUseCase})
    : super(
        SaveCompatibilityMatchState(
          status: SaveCompatibilityMatchStateStatus.initial,
        ),
      ) {
    on<SaveCompatibilityEvent>(_saveCompatibilityEvent);
  }

  Future<void> _saveCompatibilityEvent(
    SaveCompatibilityEvent event,
    Emitter<SaveCompatibilityMatchState> emit,
  ) async {
    emit(state.copyWith(status: SaveCompatibilityMatchStateStatus.loading));
    final result = await saveCompatibilityMatchUseCase.call(
      params: event.cachedResultId,
    );
    result.fold(
      (failed) => emit(
        state.copyWith(
          status: SaveCompatibilityMatchStateStatus.failed,
          errorMessage: failed.message,
        ),
      ),
      (_) => emit(
        state.copyWith(status: SaveCompatibilityMatchStateStatus.success),
      ),
    );
  }
}
