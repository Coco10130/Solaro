import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/forecast/domain/usecase/get_compatibility_insights_use_case.dart';

import 'compatibility_insights_event.dart';
import 'compatibility_insights_state.dart';

class CompatibilityInsightsBloc
    extends Bloc<CompatibilityInsightsEvent, CompatibilityInsightsState> {
  final GetCompatibilityInsightsUseCase getCompatibilityInsightsUseCase;

  CompatibilityInsightsBloc({required this.getCompatibilityInsightsUseCase})
    : super(const CompatibilityInsightsState()) {
    on<GetCompatibilityInsightsEvent>(_getCompatibilityInsightsEvent);
  }

  Future<void> _getCompatibilityInsightsEvent(
    GetCompatibilityInsightsEvent event,
    Emitter<CompatibilityInsightsState> emit,
  ) async {
    emit(state.copyWith(status: CompatibilityInsightsStateStatus.loading));
    final result = await getCompatibilityInsightsUseCase.call();

    result.fold(
      (failure) => emit(
        state.copyWith(
          errorMessage: failure.message,
          status: CompatibilityInsightsStateStatus.failure,
        ),
      ),
      (compatibilityInsightsEntity) => emit(
        state.copyWith(
          status: CompatibilityInsightsStateStatus.success,
          compatibilityInsightsEntity: compatibilityInsightsEntity,
        ),
      ),
    );
  }
}
