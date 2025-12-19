import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/home/domain/usecases/home_use_cases.dart';
import 'package:flutter_application/features/home/presentation/bloc/home_event.dart';
import 'package:flutter_application/features/home/presentation/bloc/home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeUseCases homeUseCases;
  HomeBloc({required this.homeUseCases}) : super(HomeState.initial()) {
    on<GetNatalSummaryEvent>(_getNatalSummaryEvent);
  }

  Future<void> _getNatalSummaryEvent(
    GetNatalSummaryEvent event,
    Emitter emit,
  ) async {
    emit(state.copyWith(status: HomeStateStatus.loading));
    try {
      final result = await homeUseCases.getNatalSummary();
      result.fold(
        (failure) => emit(
          state.copyWith(
            status: HomeStateStatus.failed,
            errorMessage: failure.message,
          ),
        ),
        (natalSummary) => emit(
          state.copyWith(
            status: HomeStateStatus.success,
            natalSummaryEntity: natalSummary,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: HomeStateStatus.failed,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
