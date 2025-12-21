import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/home/domain/entities/elemental_insight_entity.dart';
import 'package:flutter_application/features/home/domain/entities/natal_summary_entity.dart';
import 'package:flutter_application/features/home/domain/usecases/home_use_cases.dart';
import 'package:flutter_application/features/home/domain/entities/planetary_hours_entity.dart';
import 'package:meta/meta.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeUseCases homeUseCases;
  HomeBloc({required this.homeUseCases}) : super(HomeState.initial()) {
    on<FetchNatalSummaryEvent>(_fetchNatalSummary);
    on<FetchPlanetaryHoursEvent>(_fetchPlanetaryHours);
    on<FetchElementalInsightEvent>(_fetchElementalInsight);
  }

  Future<void> _fetchNatalSummary(
    FetchNatalSummaryEvent event,
    Emitter emit,
  ) async {
    emit(state.copyWith(natalStatus: HomeStatus.loading));
    try {
      final result = await homeUseCases.getNatalSummary();

      result.fold(
        (failure) => emit(
          state.copyWith(
            natalStatus: HomeStatus.error,
            errorMessage: failure.message,
          ),
        ),
        (natalSummary) => emit(
          state.copyWith(
            natalStatus: HomeStatus.success,
            natalSummary: natalSummary,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          natalStatus: HomeStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _fetchPlanetaryHours(
    FetchPlanetaryHoursEvent event,
    Emitter emit,
  ) async {
    emit(state.copyWith(planetaryStatus: HomeStatus.loading));
    try {
      final result = await homeUseCases.fetchPlanetaryHours();

      result.fold(
        (failure) => emit(
          state.copyWith(
            planetaryStatus: HomeStatus.error,
            errorMessage: failure.message,
          ),
        ),
        (planetaryHours) => emit(
          state.copyWith(
            planetaryStatus: HomeStatus.success,
            planetaryHours: planetaryHours,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          planetaryStatus: HomeStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _fetchElementalInsight(
    FetchElementalInsightEvent event,
    Emitter emit,
  ) async {
    emit(state.copyWith(elementalStatus: HomeStatus.loading));
    try {
      final result = await homeUseCases.fetchElementalInsight();

      result.fold(
        (failure) => emit(
          state.copyWith(
            elementalStatus: HomeStatus.error,
            errorMessage: failure.message,
          ),
        ),
        (elementalInsight) => emit(
          state.copyWith(
            elementalStatus: HomeStatus.success,
            elementalInsight: elementalInsight,
          ),
        ),
      );

      log("fetched elemental balance");
    } catch (e) {
      emit(
        state.copyWith(
          elementalStatus: HomeStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
