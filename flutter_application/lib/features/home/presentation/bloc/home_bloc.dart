import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/home/domain/usecases/home_use_cases.dart';
import 'package:flutter_application/features/shared/domain/entities/natal_summary_entity.dart';
import 'package:meta/meta.dart';
import 'package:equatable/equatable.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeUseCases homeUseCases;
  HomeBloc({required this.homeUseCases}) : super(HomeState.initial()) {
    on<FetchNatalSummaryEvent>(_fetchNatalSummary);
  }

  Future<void> _fetchNatalSummary(
    FetchNatalSummaryEvent event,
    Emitter emit,
  ) async {
    emit(state.copyWith(status: HomeStatus.loading));
    try {
      final result = await homeUseCases.getNatalSummary();

      result.fold(
        (failure) => emit(
          state.copyWith(
            status: HomeStatus.error,
            errorMessage: failure.message,
          ),
        ),
        (natalSummary) => emit(
          state.copyWith(
            status: HomeStatus.success,
            natalSummary: natalSummary,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: HomeStatus.error, errorMessage: e.toString()),
      );
    }
  }
}
