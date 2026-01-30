import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entity/user_details_entity.dart';
import 'personalization_event.dart';
import 'personalization_state.dart';

class PersonalizationBloc
    extends Bloc<PersonalizationEvent, PersonalizationState> {
  PersonalizationBloc()
    : super(PersonalizationState(status: PersonalizationStateStatus.initial)) {
    on<ShowUserData>(_showUserData);
    on<UpdateUsernameEvent>(_updateUsername);
    on<UpdateDateOfBirthEvent>(_updateDateOfBirth);
    on<UpdateTimeOfBirthEvent>(_updateTimeOfBirth);
    on<UpdatePlaceOfBirthEvent>(_updatePlaceOfBirth);
    on<UpdateGenderEvent>(_updateGender);
  }

  Future<void> _showUserData(
    ShowUserData event,
    Emitter<PersonalizationState> emit,
  ) async {
    emit(state.copyWith(status: PersonalizationStateStatus.loading));

    try {
      final request = UserDetailsEntity.fromState(state);
      log("username: ${request.username}");
      log("birth: ${request.dateOfBirth}");
      log("time: ${request.timeOfBirth}");
      log("place: ${request.placeOfBirth}");
      log("lat: ${request.lat}");
      log("lon: ${request.lon}");
      log("gender: ${request.gender}");
    } catch (e) {
      emit(state.copyWith(status: PersonalizationStateStatus.failure));
    }
  }

  void _updateUsername(
    UpdateUsernameEvent event,
    Emitter<PersonalizationState> emit,
  ) {
    emit(state.copyWith(username: event.username));
  }

  void _updateDateOfBirth(
    UpdateDateOfBirthEvent event,
    Emitter<PersonalizationState> emit,
  ) {
    emit(state.copyWith(dateOfBirth: event.dateOfBirth));
  }

  void _updateTimeOfBirth(
    UpdateTimeOfBirthEvent event,
    Emitter<PersonalizationState> emit,
  ) {
    emit(state.copyWith(timeOfBirth: event.timeOfBirth));
  }

  void _updatePlaceOfBirth(
    UpdatePlaceOfBirthEvent event,
    Emitter<PersonalizationState> emit,
  ) {
    emit(
      state.copyWith(
        placeOfBirth: event.placeOfBirth,
        lon: event.lon,
        lat: event.lat,
      ),
    );
  }

  void _updateGender(
    UpdateGenderEvent event,
    Emitter<PersonalizationState> emit,
  ) {
    emit(state.copyWith(gender: event.gender));
  }
}
