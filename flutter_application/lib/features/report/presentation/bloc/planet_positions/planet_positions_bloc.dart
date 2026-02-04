import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/report/domain/usecase/get_planet_positions_use_case.dart';

import 'planet_positions_event.dart';
import 'planet_positions_state.dart';

class PlanetPositionsBloc
    extends Bloc<PlanetPositionsEvent, PlanetPositionsState> {
  final GetPlanetPositionsUseCase getPlanetPositionsUseCase;

  PlanetPositionsBloc({required this.getPlanetPositionsUseCase})
    : super(const PlanetPositionsState()) {
    on<GetPlanetPositionsEvent>(_getPlanetPositionsEvent);
  }

  Future<void> _getPlanetPositionsEvent(
    GetPlanetPositionsEvent event,
    Emitter<PlanetPositionsState> emit,
  ) async {
    emit(state.copyWith(status: PlanetPositionsStateStatus.loading));

    final result = await getPlanetPositionsUseCase();

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: PlanetPositionsStateStatus.failure,
            errorMessage: failure.message,
          ),
        );
      },
      (planetPositionsResponseEntity) {
        emit(
          state.copyWith(
            status: PlanetPositionsStateStatus.success,
            planetPositionsResponseEntity: planetPositionsResponseEntity,
          ),
        );
      },
    );
  }
}
