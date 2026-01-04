import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_event.dart';
import 'package:flutter_application/features/connect/presentation/bloc/connect_navigation/connect_navigation_state.dart';

class ConnectNavigationBloc
    extends Bloc<ConnectNavigationEvent, ConnectNavigationState> {
  ConnectNavigationBloc() : super(ConnectNavigationState.initial()) {
    on<NextPageRequestedEvent>(_onNextPageRequested);
    on<PreviousPageRequestedEvent>(_onPreviousPageRequested);
    on<PictureEvent>(_pictureEvent);
    on<NameEvent>(_nameEvent);
    on<DateOfBirthEvent>(_dateOfBirthEvent);
    on<TimeOfBirthEvent>(_timeOfBirthEvent);
    on<PlaceOfBirthEvent>(_placeOfBirthEvent);
    on<ShowDataEvent>(_showDataEvent);
    on<StartPersonBPhaseEvent>(_startPersonBPhaseEvent);
  }

  void _onNextPageRequested(
    NextPageRequestedEvent event,
    Emitter<ConnectNavigationState> emit,
  ) {
    if (!state.isLastPage) {
      emit(state.copyWith(currentPageIndex: state.currentPageIndex + 1));
    }
  }

  void _onPreviousPageRequested(
    PreviousPageRequestedEvent event,
    Emitter<ConnectNavigationState> emit,
  ) {
    if (!state.isFirstPage) {
      emit(state.copyWith(currentPageIndex: state.currentPageIndex - 1));
    }
  }

  void _pictureEvent(PictureEvent event, Emitter<ConnectNavigationState> emit) {
    if (event.person == "personA") {
      final updatedPerson = state.personA.copyWith(picture: event.picture);
      emit(state.copyWith(personA: updatedPerson));
    } else {
      final updatedPerson = state.personB.copyWith(picture: event.picture);
      emit(state.copyWith(personB: updatedPerson));
    }
  }

  void _nameEvent(NameEvent event, Emitter<ConnectNavigationState> emit) {
    if (event.person == "personA") {
      final updatedPerson = state.personA.copyWith(name: event.name);
      emit(state.copyWith(personA: updatedPerson));
    } else {
      final updatedPerson = state.personB.copyWith(name: event.name);
      emit(state.copyWith(personB: updatedPerson));
    }
  }

  void _dateOfBirthEvent(
    DateOfBirthEvent event,
    Emitter<ConnectNavigationState> emit,
  ) {
    if (event.person == "personA") {
      final updatedPerson = state.personA.copyWith(
        dateOfBirth: event.dateOfBirth,
      );
      emit(state.copyWith(personA: updatedPerson));
    } else {
      final updatedPerson = state.personB.copyWith(
        dateOfBirth: event.dateOfBirth,
      );
      emit(state.copyWith(personB: updatedPerson));
    }
  }

  void _timeOfBirthEvent(
    TimeOfBirthEvent event,
    Emitter<ConnectNavigationState> emit,
  ) {
    if (event.person == "personA") {
      final updatedPerson = state.personA.copyWith(
        timeOfBirth: event.timeOfBirth,
      );
      emit(state.copyWith(personA: updatedPerson));
    } else {
      final updatedPerson = state.personB.copyWith(
        timeOfBirth: event.timeOfBirth,
      );
      emit(state.copyWith(personB: updatedPerson));
    }
  }

  void _placeOfBirthEvent(
    PlaceOfBirthEvent event,
    Emitter<ConnectNavigationState> emit,
  ) {
    if (event.person == "personA") {
      final updatedPerson = state.personA.copyWith(
        place: event.place,
        latitude: event.latitude,
        longitude: event.longitude,
        timezone: event.timezone,
      );
      emit(state.copyWith(personA: updatedPerson));
    } else {
      final updatedPerson = state.personB.copyWith(
        place: event.place,
        latitude: event.latitude,
        longitude: event.longitude,
        timezone: event.timezone,
      );
      emit(state.copyWith(personB: updatedPerson));
    }
  }

  void _startPersonBPhaseEvent(
    StartPersonBPhaseEvent event,
    Emitter<ConnectNavigationState> emit,
  ) {
    emit(
      state.copyWith(
        currentPageIndex: 0,
        isEditingPersonA: false,
      ),
    );
  }

  void _showDataEvent(
    ShowDataEvent event,
    Emitter<ConnectNavigationState> emit,
  ) {
    final connectNavigationState = state;
    log(
      "PICTURE OF PERSON A IN CONNECT LAYOUT ${connectNavigationState.personA.picture}",
    );
    log(
      "NAME OF PERSON A IN CONNECT LAYOUT ${connectNavigationState.personA.name}",
    );
    log(
      "DATE OF BIRTH OF PERSON A IN CONNECT LAYOUT ${connectNavigationState.personA.dateOfBirth}",
    );
    log(
      "TIME OF BIRTH PERSON A IN CONNECT LAYOUT ${connectNavigationState.personA.timeOfBirth}",
    );
    log(
      "PLACE OF BIRTH LAT PERSON A IN CONNECT LAYOUT ${connectNavigationState.personA.latitude}",
    );
    log(
      "PLACE OF BIRTH LONG PERSON A IN CONNECT LAYOUT ${connectNavigationState.personA.longitude}",
    );
    log(
      "TIMEZONE OF PERSON A IN CONNECT LAYOUT ${connectNavigationState.personA.timezone}",
    );
  }
}
