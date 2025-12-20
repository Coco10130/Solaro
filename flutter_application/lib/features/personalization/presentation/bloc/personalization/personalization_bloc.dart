import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/personalization/domain/usecases/personalization_use_cases.dart';
import 'package:flutter_application/features/shared/domain/entities/token_entity.dart';
import 'package:meta/meta.dart';

part 'personalization_event.dart';
part 'personalization_state.dart';

class PersonalizationBloc
    extends Bloc<PersonalizationEvent, PersonalizationState> {
  final PersonalizationUseCases? personalizationUseCases;

  PersonalizationBloc({required int totalPages, this.personalizationUseCases})
    : super(PersonalizationState(currentPageIndex: 0, totalPages: totalPages)) {
    on<NextPageRequestedEvent>(_onNextPageRequested);
    on<PreviousPageRequestedEvent>(_onPreviousPageRequested);
    on<GoalToggledEvent>(_onGoalToggle);
    on<DateOfBirthEvent>(_dateOfBirthEvent);
    on<TimeOfBirthEvent>(_timeOfBirthEvent);
    on<PlaceOfBirthEvent>(_placeOfBirthEvent);
    on<UsernameEvent>(_usernameEvent);
    on<SelectGenderEvent>(_selectGenderEvent);
    on<SelectRelationshipStatusEvent>(_selectRelationshipStatusEvent);
    on<SelectInterestEvent>(_selectInterestEvent);
    on<GoogleRegisterEvent>(_onGoogleRegister);
    on<ShowDataEvent>(_showDataEvent);
  }

  Future<void> _showDataEvent(
    ShowDataEvent event,
    Emitter<PersonalizationState> emit,
  ) async {
    log(
      'Show data event: ${state.selectedGoals.toList().toString()}, '
      '${state.dateOfBirth}, ${state.timeOfBirth}, '
      '${state.placeOfBirth}, '
      'Lat: ${state.longitude}, Lng: ${state.latitude}, '
      '${state.username}, ${state.selectedGender}, '
      '${state.selectedRelationshipStatus}, '
      '${state.selectedInterest.toList().toString()}',
    );
  }

  void _onNextPageRequested(
    NextPageRequestedEvent event,
    Emitter<PersonalizationState> emit,
  ) {
    if (!state.isLastPage) {
      emit(state.copyWith(currentPageIndex: state.currentPageIndex + 1));
    }
  }

  void _onPreviousPageRequested(
    PreviousPageRequestedEvent event,
    Emitter<PersonalizationState> emit,
  ) {
    if (!state.isFirstPage) {
      emit(state.copyWith(currentPageIndex: state.currentPageIndex - 1));
    }
  }

  void _onGoalToggle(
    GoalToggledEvent event,
    Emitter<PersonalizationState> emit,
  ) {
    final updatedGoals = Set<String>.from(state.selectedGoals);

    if (updatedGoals.contains(event.goalText)) {
      updatedGoals.remove(event.goalText);
    } else {
      updatedGoals.add(event.goalText);
    }

    emit(state.copyWith(selectedGoals: updatedGoals));
  }

  void _dateOfBirthEvent(
    DateOfBirthEvent event,
    Emitter<PersonalizationState> emit,
  ) {
    emit(state.copyWith(dateOfBirth: event.dateOfBirth));
  }

  void _timeOfBirthEvent(
    TimeOfBirthEvent event,
    Emitter<PersonalizationState> emit,
  ) {
    emit(state.copyWith(timeOfBirth: event.timeOfBirth));
  }

  void _placeOfBirthEvent(
    PlaceOfBirthEvent event,
    Emitter<PersonalizationState> emit,
  ) {
    emit(
      state.copyWith(
        placeOfBirth: event.placeOfBirth,
        longitude: event.longitude,
        latitude: event.latitude,
      ),
    );
  }

  void _usernameEvent(UsernameEvent event, Emitter<PersonalizationState> emit) {
    emit(state.copyWith(username: event.username));
  }

  void _selectGenderEvent(
    SelectGenderEvent event,
    Emitter<PersonalizationState> emit,
  ) {
    emit(state.copyWith(selectedGender: event.genderText));
  }

  void _selectRelationshipStatusEvent(
    SelectRelationshipStatusEvent event,
    Emitter<PersonalizationState> emit,
  ) {
    emit(
      state.copyWith(selectedRelationshipStatus: event.relationshipStatusText),
    );
  }

  void _selectInterestEvent(
    SelectInterestEvent event,
    Emitter<PersonalizationState> emit,
  ) {
    final updatedInterest = Set<String>.from(state.selectedInterest);

    if (updatedInterest.contains(event.selectInterest)) {
      updatedInterest.remove(event.selectInterest);
    } else {
      updatedInterest.add(event.selectInterest);
    }

    emit(state.copyWith(selectedInterest: updatedInterest));
  }

  Future<void> _onGoogleRegister(
    GoogleRegisterEvent event,
    Emitter<PersonalizationState> emit,
  ) async {
    if (personalizationUseCases == null) {
      emit(
        state.copyWith(
          status: PersonalizationStatus.error,
          errorMessage: 'PersonalizationUseCases not provided',
        ),
      );
      return;
    }

    emit(state.copyWith(status: PersonalizationStatus.loading));

    try {
      final result = await personalizationUseCases!.googleRegister();
      result.fold(
        (failure) => emit(
          state.copyWith(
            status: PersonalizationStatus.error,
            errorMessage: failure.message,
          ),
        ),
        (token) => emit(
          state.copyWith(status: PersonalizationStatus.success, token: token),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: PersonalizationStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
