import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/forecast/domain/usecase/get_growth_opportunity_use_case.dart';

import 'growth_opportunity_event.dart';
import 'growth_opportunity_state.dart';

class GrowthOpportunityBloc
    extends Bloc<GrowthOpportunityEvent, GrowthOpportunityState> {
  final GetGrowthOpportunityUseCase getGrowthOpportunityUseCase;

  GrowthOpportunityBloc({required this.getGrowthOpportunityUseCase})
    : super(const GrowthOpportunityState()) {
    on<GetGrowthOpportunityEvent>(_getGrowthOpportunityEvent);
  }

  Future<void> _getGrowthOpportunityEvent(
    GetGrowthOpportunityEvent event,
    Emitter<GrowthOpportunityState> emit,
  ) async {
    emit(state.copyWith(status: GrowthOpportunityStateStatus.loading));

    final result = await getGrowthOpportunityUseCase.call();

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: GrowthOpportunityStateStatus.error,
            errorMessage: failure.message,
          ),
        );
      },
      (growthOpportunity) {
        emit(
          state.copyWith(
            status: GrowthOpportunityStateStatus.success,
            growthOpportunity: growthOpportunity,
          ),
        );
      },
    );
  }
}
