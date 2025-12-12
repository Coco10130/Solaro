part of 'personalization_bloc.dart';

@immutable
class PersonalizationState {
  final int currentPageIndex;
  final int totalPages;
  final Set<String> selectedGoals;

  const PersonalizationState({
    required this.currentPageIndex,
    required this.totalPages,
    this.selectedGoals = const {},
  });

  bool get isFirstPage => currentPageIndex == 0;
  bool get isLastPage => currentPageIndex >= totalPages - 1;
  double get progress => (currentPageIndex + 1) / totalPages;

  PersonalizationState copyWith({
    int? currentPageIndex,
    int? totalPages,
    Set<String>? selectedGoals,
  }) {
    return PersonalizationState(
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
      totalPages: totalPages ?? this.totalPages,
      selectedGoals: selectedGoals ?? this.selectedGoals,
    );
  }

  List<Object?> get props => [currentPageIndex, totalPages, selectedGoals];
}
