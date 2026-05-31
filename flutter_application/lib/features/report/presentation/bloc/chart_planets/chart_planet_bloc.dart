import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/report/domain/usecase/get_chart_planets_use_case.dart';

import 'chart_planet_event.dart';
import 'chart_planet_state.dart';

class ChartPlanetBloc extends Bloc<ChartPlanetEvent, ChartPlanetState> {
  final GetChartPlanetsUseCase getChartPlanetsUseCase;

  ChartPlanetBloc({required this.getChartPlanetsUseCase})
    : super(const ChartPlanetState(status: ChartPlanetStateStatus.initial)) {
    on<GetChartPlanet>(_getChartPlanets);
  }

  FutureOr<void> _getChartPlanets(
    GetChartPlanet event,
    Emitter<ChartPlanetState> emit,
  ) async {
    emit(state.copyWith(status: ChartPlanetStateStatus.loading));
    try {
      final result = await getChartPlanetsUseCase.call();
      result.fold(
        (failure) => emit(
          state.copyWith(
            status: ChartPlanetStateStatus.failure,
            errorMessage: failure.message,
          ),
        ),
        (entity) => emit(
          state.copyWith(
            status: ChartPlanetStateStatus.success,
            entity: entity,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ChartPlanetStateStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
