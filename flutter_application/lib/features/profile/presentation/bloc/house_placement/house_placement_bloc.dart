import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/profile/domain/usecases/get_house_placement_use_case.dart';

import 'house_placement_event.dart';
import 'house_placement_state.dart';

class HousePlacementBloc
    extends Bloc<HousePlacementEvent, HousePlacementState> {
  final GetHousePlacementUseCase getHousePlacementUseCase;

  HousePlacementBloc({required this.getHousePlacementUseCase})
    : super(HousePlacementState()) {
    on<GetHousePlacementEvent>(_getHousePlacementEvent);
  }

  Future<void> _getHousePlacementEvent(
    GetHousePlacementEvent event,
    Emitter<HousePlacementState> emit,
  ) async {
    final result = await getHousePlacementUseCase.call();
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: HousePlacementStateStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (housePlacement) => emit(
        state.copyWith(
          status: HousePlacementStateStatus.success,
          housePlacement: housePlacement,
        ),
      ),
    );
  }
}
