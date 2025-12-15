part of 'personalization_bloc.dart';

@immutable
class PersonalizationState {
  final int currentPageIndex;
  final int totalPages;
  final Set<String> selectedGoals;
  final String selectedGender;
  final String selectedRelationshipStatus;

  const PersonalizationState({
    required this.currentPageIndex,
    required this.totalPages,
    this.selectedGoals = const {},
    this.selectedGender = '',
    this.selectedRelationshipStatus = '',
  });

  bool get isFirstPage => currentPageIndex == 0;
  bool get isLastPage => currentPageIndex >= totalPages - 1;
  double get progress => (currentPageIndex + 1) / totalPages;

  PersonalizationState copyWith({
    int? currentPageIndex,
    int? totalPages,
    Set<String>? selectedGoals,
    String? selectedGender,
    String? selectedRelationshipStatus,
  }) {
    return PersonalizationState(
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
      totalPages: totalPages ?? this.totalPages,
      selectedGoals: selectedGoals ?? this.selectedGoals,
      selectedGender: selectedGender ?? this.selectedGender,
      selectedRelationshipStatus:
          selectedRelationshipStatus ?? this.selectedRelationshipStatus,
    );
  }

  List<Object?> get props => [
    currentPageIndex,
    totalPages,
    selectedGoals,
    selectedGender,
  ];
}
