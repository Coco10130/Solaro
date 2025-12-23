import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/personalization/domain/entities/create_account_request_entity.dart';
import 'package:flutter_application/features/personalization/domain/usecases/personalization_use_cases.dart';
import 'package:flutter_application/features/shared/domain/entities/auth_response_entity.dart';
import 'package:meta/meta.dart';

part 'personalization_event.dart';
part 'personalization_state.dart';

class PersonalizationBloc
    extends Bloc<PersonalizationEvent, PersonalizationState> {
  final PersonalizationUseCases personalizationUseCases;

  PersonalizationBloc({
    required int totalPages,
    required this.personalizationUseCases,
  }) : super(
         PersonalizationState(currentPageIndex: 0, totalPages: totalPages),
       ) {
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
    on<CreateAccountEvent>(_createAccountEvent);
  }

  Future<void> _createAccountEvent(
    CreateAccountEvent event,
    Emitter emit,
  ) async {
    // Start
    emit(state.copyWith(status: PersonalizationStatus.loading, percent: 0.0));

    try {
      final request = CreateAccountRequestEntity.fromState(state);

      // Show "in progress"
      emit(state.copyWith(percent: 0.5));

      final result = await personalizationUseCases.createAccount(request);

      result.fold(
        (failure) => emit(
          state.copyWith(
            status: PersonalizationStatus.error,
            errorMessage: failure.message,
          ),
        ),
        (_) => emit(
          state.copyWith(status: PersonalizationStatus.success, percent: 1.0),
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

  Future<void> _onGoogleRegister(
    GoogleRegisterEvent event,
    Emitter<PersonalizationState> emit,
  ) async {
    emit(state.copyWith(status: PersonalizationStatus.loading));
    try {
      final result = await personalizationUseCases.googleRegister();
      result.fold(
        (failure) => emit(
          state.copyWith(
            status: PersonalizationStatus.error,
            errorMessage: failure.message,
          ),
        ),
        (authResponse) => emit(
          state.copyWith(
            status: PersonalizationStatus.success,
            authResponse: authResponse,
          ),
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

  Future<void> _showDataEvent(
    ShowDataEvent event,
    Emitter<PersonalizationState> emit,
  ) async {
    // log(
    //   'Show data event: ${state.selectedGoals.toList().toString()}, '
    //   '${state.dateOfBirth}, ${state.timeOfBirth}, '
    //   '${state.placeOfBirth}, '
    //   'Lat: ${state.longitude}, Lng: ${state.latitude}, '
    //   '${state.username}, ${state.selectedGender}, '
    //   '${state.selectedRelationshipStatus}, '
    //   '${state.selectedInterest.toList().toString()}',
    // );
    final request = CreateAccountRequestEntity.fromState(state);
    log('CreateAccountRequestEntity:');
    log('Goals: ${request.goalsLists}');
    log('Interests: ${request.interests}');
    log('Birth Date: ${request.birthDate}');
    log('Birth Time: ${request.birthTime}');
    log('Timezone: ${request.timezone}');
    log('Longitude: ${request.lon}');
    log('Latitude: ${request.lat}');
    log('Birth Place: ${request.birthPlace}');
    log('Gender: ${request.gender}');
    log('Contact: ${request.contact}');
    log('Zodiac Sign: ${request.zodiacSign}');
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
}
