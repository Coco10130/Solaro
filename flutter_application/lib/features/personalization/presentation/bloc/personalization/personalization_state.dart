part of 'personalization_bloc.dart';

enum PersonalizationStatus { initial, loading, success, error }

@immutable
class PersonalizationState extends Equatable {
  final int currentPageIndex;
  final int totalPages;
  final Set<String> selectedGoals;
  final Set<String> selectedInterest;
  final String dateOfBirth;
  final String timeOfBirth;
  final String timezone;
  final String placeOfBirth;
  final double? longitude;
  final double? latitude;
  final String username;
  final String selectedGender;
  final String selectedRelationshipStatus;
  final PersonalizationStatus status;
  final AuthResponseEntity? authResponse;
  final String? errorMessage;
  final double percent;

  PersonalizationState({
    required this.currentPageIndex,
    required this.totalPages,
    this.status = PersonalizationStatus.initial,
    this.authResponse,
    this.errorMessage,
    Set<String> selectedGoals = const <String>{},
    this.dateOfBirth = '',
    this.timeOfBirth = '',
    this.placeOfBirth = '',
    this.longitude,
    this.timezone = '',
    this.latitude,
    this.username = '',
    this.selectedGender = '',
    this.selectedRelationshipStatus = '',
    Set<String> selectedInterest = const <String>{},
    this.percent = 0.0,
  }) : selectedGoals = Set.unmodifiable(selectedGoals),
       selectedInterest = Set.unmodifiable(selectedInterest);

  bool get isFirstPage => currentPageIndex == 0;
  bool get isLastPage => currentPageIndex >= totalPages - 1;
  double get progress => (currentPageIndex + 1) / totalPages;

  PersonalizationState copyWith({
    int? currentPageIndex,
    int? totalPages,
    Set<String>? selectedGoals,
    String? dateOfBirth,
    String? timeOfBirth,
    String? placeOfBirth,
    double? longitude,
    double? latitude,
    String? username,
    String? timezone,
    String? selectedGender,
    String? selectedRelationshipStatus,
    PersonalizationStatus? status,
    AuthResponseEntity? authResponse,
    String? errorMessage,
    Set<String>? selectedInterest,
    double? percent,
  }) {
    return PersonalizationState(
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
      totalPages: totalPages ?? this.totalPages,
      selectedGoals: selectedGoals ?? this.selectedGoals,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      timeOfBirth: timeOfBirth ?? this.timeOfBirth,
      placeOfBirth: placeOfBirth ?? this.placeOfBirth,
      longitude: longitude ?? this.longitude,
      latitude: latitude ?? this.latitude,
      timezone: timezone ?? this.timezone,
      username: username ?? this.username,
      selectedGender: selectedGender ?? this.selectedGender,
      selectedRelationshipStatus:
          selectedRelationshipStatus ?? this.selectedRelationshipStatus,
      selectedInterest: selectedInterest ?? this.selectedInterest,
      status: status ?? this.status,
      authResponse: authResponse ?? this.authResponse,
      errorMessage: errorMessage ?? this.errorMessage,
      percent: percent ?? this.percent,
    );
  }

  @override
  List<Object?> get props => [
    currentPageIndex,
    totalPages,
    selectedGoals,
    dateOfBirth,
    timeOfBirth,
    placeOfBirth,
    timezone,
    longitude,
    latitude,
    username,
    selectedGender,
    selectedRelationshipStatus,
    selectedInterest,
    status,
    authResponse,
    errorMessage,
    percent,
  ];
}
