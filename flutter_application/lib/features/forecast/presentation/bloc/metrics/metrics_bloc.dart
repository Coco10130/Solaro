import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/forecast/domain/usecase/get_metrics_use_case.dart';

import 'metrics_event.dart';
import 'metrics_state.dart';

class MetricsBloc extends Bloc<MetricsEvent, MetricsState> {
  final GetMetricsUseCase getMetricsUseCase;

  MetricsBloc({required this.getMetricsUseCase}) : super(const MetricsState()) {
    on<GetMetricsEvent>(_getMetricsEvent);
  }

  Future<void> _getMetricsEvent(
    GetMetricsEvent event,
    Emitter<MetricsState> emit,
  ) async {
    emit(state.copyWith(status: MetricsStateStatus.loading));

    final result = await getMetricsUseCase.call();

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: MetricsStateStatus.failure,
            errorMessage: failure.message,
          ),
        );
      },
      (metricsEntity) {
        emit(
          state.copyWith(
            status: MetricsStateStatus.success,
            metricsEntity: metricsEntity,
          ),
        );
      },
    );
  }
}
