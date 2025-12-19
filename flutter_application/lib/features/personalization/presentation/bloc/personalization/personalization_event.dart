part of 'personalization_bloc.dart';

abstract class PersonalizationEvent extends Equatable {
  const PersonalizationEvent();

  @override
  List<Object?> get props => [];
}

class NextPageRequestedEvent extends PersonalizationEvent {}

class PreviousPageRequestedEvent extends PersonalizationEvent {}

class GoToPageRequested extends PersonalizationEvent {
  final int pageIndex;

  const GoToPageRequested(this.pageIndex);

  @override
  List<Object?> get props => [pageIndex];
}

class GoalToggledEvent extends PersonalizationEvent {
  final String goalText;

  const GoalToggledEvent(this.goalText);

  @override
  List<Object?> get props => [goalText];
}

class SelectGenderEvent extends PersonalizationEvent {
  final String genderText;

  const SelectGenderEvent(this.genderText);

  @override
  List<Object?> get props => [genderText];
}

class SelectRelationshipStatusEvent extends PersonalizationEvent {
  final String relationshipStatusText;

  const SelectRelationshipStatusEvent(this.relationshipStatusText);

  @override
  List<Object?> get props => [relationshipStatusText];
}

class SelectInterestEvent extends PersonalizationEvent {
  final String selectInterest;

  const SelectInterestEvent(this.selectInterest);

  @override
  List<Object?> get props => [selectInterest];
}

class GoogleRegisterEvent extends PersonalizationEvent {}
