import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:flutter_application/features/personalization/domain/entity/personalization_entity.dart';

import 'navigation_event.dart';
import 'navigation_state.dart';

class NavigationBloc extends Bloc<NavigationEvent, NavigationState> {
  NavigationBloc()
    : super(NavigationState(status: NavigationStateStatus.initial)) {
    on<NextPageRequestedEvent>(_nextPageRequestedEvent);
    on<PreviousPageRequestedEvent>(_previousPageRequestedEvent);
    on<GoalToggledEvent>(_onGoalToggle);
    on<DateOfBirthEvent>(_dateOfBirthEvent);
    on<TimeOfBirthEvent>(_timeOfBirthEvent);
    on<PlaceOfBirthEvent>(_placeOfBirthEvent);
    on<UsernameEvent>(_usernameEvent);
    on<SelectGenderEvent>(_selectGenderEvent);
    on<SelectRelationshipStatusEvent>(_selectRelationshipStatusEvent);
    on<SelectInterestEvent>(_selectInterestEvent);
    on<ShowDataEvent>(_showDataEvent);
  }

  void _nextPageRequestedEvent(
    NextPageRequestedEvent event,
    Emitter<NavigationState> emit,
  ) {
    if (!state.isLastPage) {
      emit(state.copyWith(currentPageIndex: state.currentPageIndex + 1));
    }
  }

  void _previousPageRequestedEvent(
    PreviousPageRequestedEvent event,
    Emitter<NavigationState> emit,
  ) {
    if (!state.isFirstPage) {
      emit(state.copyWith(currentPageIndex: state.currentPageIndex - 1));
    }
  }

  void _onGoalToggle(GoalToggledEvent event, Emitter<NavigationState> emit) {
    final updatedGoals = Set<String>.from(state.goals);

    if (updatedGoals.contains(event.goalText)) {
      updatedGoals.remove(event.goalText);
    } else {
      updatedGoals.add(event.goalText);
    }

    emit(state.copyWith(goals: updatedGoals));
  }

  Future<void> _showDataEvent(
    ShowDataEvent event,
    Emitter<NavigationState> emit,
  ) async {
    final request = PersonalizationEntity.fromState(state);
    log('CreateAccountRequestEntity:');
    log('Goals: ${request.goals}');
    log('Interests: ${request.interest}');
    log('Birth Date: ${request.birthDate}');
    log('Birth Time: ${request.timeOfBirth}');
    log('Longitude: ${request.lon}');
    log('Latitude: ${request.lat}');
    log('Birth Place: ${request.placeOfBirth}');
    log('Gender: ${request.gender}');
  }


  void _dateOfBirthEvent(
    DateOfBirthEvent event,
    Emitter<NavigationState> emit,
  ) {
    emit(state.copyWith(dateOfBirth: event.dateOfBirth));
  }

  void _timeOfBirthEvent(
    TimeOfBirthEvent event,
    Emitter<NavigationState> emit,
  ) {
    emit(state.copyWith(timeOfBirth: event.timeOfBirth));
  }

  void _placeOfBirthEvent(
    PlaceOfBirthEvent event,
    Emitter<NavigationState> emit,
  ) {
    emit(
      state.copyWith(
        placeOfBirth: event.placeOfBirth,
        longitude: event.longitude,
        latitude: event.latitude,
      ),
    );
  }

  void _usernameEvent(UsernameEvent event, Emitter<NavigationState> emit) {
    emit(state.copyWith(username: event.username));
  }

  void _selectGenderEvent(
    SelectGenderEvent event,
    Emitter<NavigationState> emit,
  ) {
    emit(state.copyWith(gender: event.genderText));
  }

  void _selectRelationshipStatusEvent(
    SelectRelationshipStatusEvent event,
    Emitter<NavigationState> emit,
  ) {
    emit(
      state.copyWith(relationshipStatus: event.relationshipStatusText),
    );
  }

  void _selectInterestEvent(
    SelectInterestEvent event,
    Emitter<NavigationState> emit,
  ) {
    final updatedInterest = Set<String>.from(state.interests);

    if (updatedInterest.contains(event.selectInterest)) {
      updatedInterest.remove(event.selectInterest);
    } else {
      updatedInterest.add(event.selectInterest);
    }

    emit(state.copyWith(interests: updatedInterest));
  }
}
