import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/profile/domain/usecases/get_natal_chart_response_use_case.dart';

import 'natal_chart_event.dart';
import 'natal_chart_state.dart';

class NatalChartBloc extends Bloc<NatalChartEvent, NatalChartState> {
  final GetNatalChartResponseUseCase getNatalChartResponseUseCase;

  NatalChartBloc({required this.getNatalChartResponseUseCase})
    : super(const NatalChartState()) {
    on<GetNatalChartResponseEvent>(_getNatalChartResponseEvent);
  }

  Future<void> _getNatalChartResponseEvent(
    GetNatalChartResponseEvent event,
    Emitter<NatalChartState> emit,
  ) async {
    emit(state.copyWith(status: NatalChartStateStatus.loading));
    final result = await getNatalChartResponseUseCase.call();
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: NatalChartStateStatus.error,
            errorMessage: failure.message,
          ),
        );
      },
      (natalChartResponseEntity) {
        emit(
          state.copyWith(
            status: NatalChartStateStatus.success,
            natalChartResponseEntity: natalChartResponseEntity,
          ),
        );
      },
    );
  }
}
