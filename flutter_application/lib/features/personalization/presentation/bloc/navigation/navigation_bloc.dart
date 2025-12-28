import 'package:bloc/bloc.dart';

import 'navigation_event.dart';
import 'navigation_state.dart';

class NavigationBloc extends Bloc<NavigationEvent, NavigationState> {
  NavigationBloc()
    : super(NavigationState(stateStatus: NavigationStateStatus.initial)) {
    on<NextPageRequestedEvent>(_nextPageRequestedEvent);
    on<PreviousPageRequestedEvent>(_previousPageRequestedEvent);
    on<GoalToggledEvent>(_onGoalToggle);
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

  void _onGoalToggle(
    GoalToggledEvent event,
    Emitter<NavigationState> emit,
  ) {
    final updatedGoals = Set<String>.from(state.goals);

    if (updatedGoals.contains(event.goalText)) {
      updatedGoals.remove(event.goalText);
    } else {
      updatedGoals.add(event.goalText);
    }

    emit(state.copyWith(goals: updatedGoals));
  }
}
