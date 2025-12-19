import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'personalization_event.dart';
part 'personalization_state.dart';

class PersonalizationBloc
    extends Bloc<PersonalizationEvent, PersonalizationState> {
  PersonalizationBloc({required int totalPages})
    : super(PersonalizationState(currentPageIndex: 0, totalPages: totalPages)) {
    on<NextPageRequestedEvent>(_onNextPageRequested);
    on<PreviousPageRequestedEvent>(_onPreviousPageRequested);
    on<GoalToggledEvent>(_onGoalToggle);
    on<SelectGenderEvent>(_selectGenderEvent);
    on<SelectRelationshipStatusEvent>(_selectRelationshipStatusEvent);
    on<SelectInterestEvent>(_selectInterestEvent);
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
    emit(state.copyWith(selectedInterest: event.selectInterest));
  }
}
