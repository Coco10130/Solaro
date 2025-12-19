part of 'personalization_bloc.dart';

@immutable
class PersonalizationState extends Equatable {
  final int currentPageIndex;
  final int totalPages;
  final Set<String> selectedGoals;
  final String selectedGender;
  final String selectedRelationshipStatus;
  final String selectedInterest;

  PersonalizationState({
    required this.currentPageIndex,
    required this.totalPages,
    Set<String> selectedGoals = const {},
    this.selectedGender = '',
    this.selectedRelationshipStatus = '',
    this.selectedInterest = '',
  }) : selectedGoals = Set.unmodifiable(selectedGoals);

  bool get isFirstPage => currentPageIndex == 0;
  bool get isLastPage => currentPageIndex >= totalPages - 1;
  double get progress => (currentPageIndex + 1) / totalPages;

  PersonalizationState copyWith({
    int? currentPageIndex,
    int? totalPages,
    Set<String>? selectedGoals,
    String? selectedGender,
    String? selectedRelationshipStatus,
    String? selectedInterest,
  }) {
    return PersonalizationState(
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
      totalPages: totalPages ?? this.totalPages,
      selectedGoals: selectedGoals ?? this.selectedGoals,
      selectedGender: selectedGender ?? this.selectedGender,
      selectedRelationshipStatus:
          selectedRelationshipStatus ?? this.selectedRelationshipStatus,
      selectedInterest: selectedInterest ?? this.selectedInterest,
    );
  }

  @override
  List<Object?> get props => [
    currentPageIndex,
    totalPages,
    selectedGoals,
    selectedGender,
    selectedRelationshipStatus,
    selectedInterest,
  ];
}
