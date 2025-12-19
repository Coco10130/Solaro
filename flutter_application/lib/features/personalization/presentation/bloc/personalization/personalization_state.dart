part of 'personalization_bloc.dart';

enum PersonalizationStatus { initial, loading, success, error }

@immutable
class PersonalizationState extends Equatable {
  final int currentPageIndex;
  final int totalPages;
  final Set<String> selectedGoals;
  final String selectedGender;
  final String selectedRelationshipStatus;
  final String selectedInterest;
  final PersonalizationStatus status;
  final TokenEntity? token;
  final String? errorMessage;

  const PersonalizationState({
    required this.currentPageIndex,
    required this.totalPages,
    this.selectedGoals = const {},
    this.selectedGender = '',
    this.selectedRelationshipStatus = '',
    this.selectedInterest = '',
    this.status = PersonalizationStatus.initial,
    this.token,
    this.errorMessage,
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
    String? selectedInterest,
    PersonalizationStatus? status,
    TokenEntity? token,
    String? errorMessage,
  }) {
    return PersonalizationState(
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
      totalPages: totalPages ?? this.totalPages,
      selectedGoals: selectedGoals ?? this.selectedGoals,
      selectedGender: selectedGender ?? this.selectedGender,
      selectedRelationshipStatus:
          selectedRelationshipStatus ?? this.selectedRelationshipStatus,
      selectedInterest: selectedInterest ?? this.selectedInterest,
      status: status ?? this.status,
      token: token ?? this.token,
      errorMessage: errorMessage ?? this.errorMessage,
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
    selectedRelationshipStatus,
    status,
    token,
    errorMessage,
  ];
}
