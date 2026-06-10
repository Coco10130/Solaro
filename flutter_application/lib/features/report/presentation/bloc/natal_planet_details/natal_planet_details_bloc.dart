import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/report/domain/usecase/get_natal_planet_details_use_case.dart';

import 'natal_planet_details_event.dart';
import 'natal_planet_details_state.dart';

class NatalPlanetDetailsBloc
    extends Bloc<NatalPlanetDetailsEvent, NatalPlanetDetailsState> {
  final GetNatalPlanetDetailsUseCase getNatalPlanetDetailsUseCase;

  NatalPlanetDetailsBloc({required this.getNatalPlanetDetailsUseCase})
    : super(
        const NatalPlanetDetailsState(
          status: NatalPlanetDetailsStateStatus.initial,
        ),
      ) {
    on<GetNatalPlanetDetails>(_getNatalPlanetDetails);
  }

  Future<void> _getNatalPlanetDetails(
    GetNatalPlanetDetails event,
    Emitter<NatalPlanetDetailsState> emit,
  ) async {
    emit(state.copyWith(status: NatalPlanetDetailsStateStatus.loading));
    try {
      final result = await getNatalPlanetDetailsUseCase.call(
        params: event.planet,
      );
      result.fold(
        (failure) => emit(
          state.copyWith(
            status: NatalPlanetDetailsStateStatus.failure,
            errorMessage: failure.message,
          ),
        ),
        (entity) => emit(
          state.copyWith(
            status: NatalPlanetDetailsStateStatus.success,
            entity: entity,
          ),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: NatalPlanetDetailsStateStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
