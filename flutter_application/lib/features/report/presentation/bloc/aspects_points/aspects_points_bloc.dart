import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/report/domain/usecase/get_aspect_points_use_case.dart';

import 'aspects_points_event.dart';
import 'aspects_points_state.dart';

class AspectsPointsBloc extends Bloc<AspectsPointsEvent, AspectsPointsState> {
  final GetAspectPointsUseCase getAspectPointsUseCase;

  AspectsPointsBloc({required this.getAspectPointsUseCase})
    : super(const AspectsPointsState()) {
    on<GetAspectsPointsEvent>(_getAspectsPointsEvent);
  }

  Future<void> _getAspectsPointsEvent(
    GetAspectsPointsEvent event,
    Emitter<AspectsPointsState> emit,
  ) async {
    emit(state.copyWith(status: AspectsPointsStateStatus.loading));
    final result = await getAspectPointsUseCase.call();
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: AspectsPointsStateStatus.error,
            errorMessage: failure.message,
          ),
        );
      },
      (aspectsPointsResponseEntity) {
        emit(
          state.copyWith(
            status: AspectsPointsStateStatus.success,
            aspectsPointsResponseEntity: aspectsPointsResponseEntity,
          ),
        );
      },
    );
  }
}
