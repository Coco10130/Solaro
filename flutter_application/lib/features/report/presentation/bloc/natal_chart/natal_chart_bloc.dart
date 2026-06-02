import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/report/domain/usecase/get_natal_chart_use_case.dart';

import 'natal_chart_event.dart';
import 'natal_chart_state.dart';

class NatalChartBloc extends Bloc<NatalChartEvent, NatalChartState> {
  final GetNatalChartUseCase getNatalChartUseCase;

  NatalChartBloc({required this.getNatalChartUseCase})
    : super(const NatalChartState(status: NatalChartStateStatus.initial)) {
    on<GetNatalChart>(_getChartPlanets);
  }

  FutureOr<void> _getChartPlanets(
    GetNatalChart event,
    Emitter<NatalChartState> emit,
  ) async {
    emit(state.copyWith(status: NatalChartStateStatus.loading));
    try {
      final result = await getNatalChartUseCase.call();
      result.fold(
        (failure) => emit(
          state.copyWith(
            status: NatalChartStateStatus.failure,
            errorMessage: failure.message,
          ),
        ),
        (entity) => emit(
          state.copyWith(
            status: NatalChartStateStatus.success,
            entity: entity,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: NatalChartStateStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
