import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/home/domain/usecases/natal_summary_use_case.dart';
import 'package:flutter_application/features/home/presentation/bloc/home/home_event.dart';
import 'package:flutter_application/features/home/presentation/bloc/home/home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final NatalSummaryUseCase natalSummaryUseCase;

  HomeBloc({required this.natalSummaryUseCase})
    : super(HomeState(status: HomeStateStatus.initial)) {
    on<FetchNatalSummaryEvent>(_fetchNatalSummary);
  }

  Future<void> _fetchNatalSummary(
    FetchNatalSummaryEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(status: HomeStateStatus.loading));
    final result = await natalSummaryUseCase.call();
    result.fold(
      (failed) => {
        emit(
          state.copyWith(
            status: HomeStateStatus.failed,
            errorMessage: failed.message,
          ),
        ),
      },
      (success) => {
        emit(
          state.copyWith(
            status: HomeStateStatus.success,
            natalSummaryEntity: success,
          ),
        ),
      },
    );
  }
}
