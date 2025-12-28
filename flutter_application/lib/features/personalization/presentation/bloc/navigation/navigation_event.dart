import 'package:equatable/equatable.dart';

abstract class NavigationEvent extends Equatable {
  const NavigationEvent();

  @override
  List<Object?> get props => [];
}

class NextPageRequestedEvent extends NavigationEvent {}

class PreviousPageRequestedEvent extends NavigationEvent {}

class GoalToggledEvent extends NavigationEvent {
  final String goalText;

  const GoalToggledEvent(this.goalText);

  @override
  List<Object?> get props => [goalText];
}
