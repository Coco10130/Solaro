import 'package:flutter_application/features/home/domain/usecases/get_daily_affirmation_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'daily_affirmation_event.dart';
import 'daily_affirmation_state.dart';

class DailyAffirmationBloc
    extends Bloc<DailyAffirmationEvent, DailyAffirmationState> {
  final GetDailyAffirmationUseCase getDailyAffirmationUseCase;

  DailyAffirmationBloc({required this.getDailyAffirmationUseCase})
    : super(const DailyAffirmationState()) {
    on<GetDailyAffirmationEvent>(_getDailyAffirmationEvent);
  }

  Future<void> _getDailyAffirmationEvent(
    GetDailyAffirmationEvent event,
    Emitter<DailyAffirmationState> emit,
  ) async {
    emit(state.copyWith(status: DailyAffirmationStateStatus.loading));
    try {
      final result = await getDailyAffirmationUseCase.call();
      result.fold(
        (failure) => emit(
          state.copyWith(
            status: DailyAffirmationStateStatus.failure,
            errorMessage: failure.message,
          ),
        ),
        (affirmation) => emit(
          state.copyWith(
            status: DailyAffirmationStateStatus.success,
            affirmation: affirmation,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: DailyAffirmationStateStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
