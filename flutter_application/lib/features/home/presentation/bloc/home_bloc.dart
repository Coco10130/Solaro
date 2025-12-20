import 'package:bloc/bloc.dart';
<<<<<<< HEAD
import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/home/domain/usecases/home_use_cases.dart';
import 'package:flutter_application/features/shared/domain/entities/natal_summary_entity.dart';
import 'package:meta/meta.dart';
import 'package:equatable/equatable.dart';

part 'home_event.dart';
part 'home_state.dart';
=======
import 'package:flutter_application/features/home/domain/usecases/home_use_cases.dart';
import 'package:flutter_application/features/home/presentation/bloc/home_event.dart';
import 'package:flutter_application/features/home/presentation/bloc/home_state.dart';
>>>>>>> 65abf4590d98b7a4d87f2d8e3cc4da2aa1ef60da

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeUseCases homeUseCases;
  HomeBloc({required this.homeUseCases}) : super(HomeState.initial()) {
<<<<<<< HEAD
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
=======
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
>>>>>>> 65abf4590d98b7a4d87f2d8e3cc4da2aa1ef60da
            errorMessage: failure.message,
          ),
        ),
        (natalSummary) => emit(
          state.copyWith(
<<<<<<< HEAD
            status: HomeStatus.success,
            natalSummary: natalSummary,
=======
            status: HomeStateStatus.success,
            natalSummaryEntity: natalSummary,
>>>>>>> 65abf4590d98b7a4d87f2d8e3cc4da2aa1ef60da
          ),
        ),
      );
    } catch (e) {
      emit(
<<<<<<< HEAD
        state.copyWith(status: HomeStatus.error, errorMessage: e.toString()),
=======
        state.copyWith(
          status: HomeStateStatus.failed,
          errorMessage: e.toString(),
        ),
>>>>>>> 65abf4590d98b7a4d87f2d8e3cc4da2aa1ef60da
      );
    }
  }
}
