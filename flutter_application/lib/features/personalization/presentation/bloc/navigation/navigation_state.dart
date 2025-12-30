import 'package:equatable/equatable.dart';

import '../../widgets/personalization_layout.dart';

enum NavigationStateStatus { initial, loading, loaded, error, success }

class NavigationState extends Equatable {
  final int currentPageIndex;
  final NavigationStateStatus status;
  final double percent;
  final Set<String> goals;
  final String dateOfBirth;
  final String timeOfBirth;
  final String placeOfBirth;
  final double? longitude;
  final double? latitude;
  final String username;
  final String gender;
  final String relationshipStatus;
  final Set<String> interests;
  final String? errorMessage;

  NavigationState({
    this.currentPageIndex = 0,
    this.status = NavigationStateStatus.initial,
    Set<String> goals = const <String>{},
    this.dateOfBirth = '',
    this.timeOfBirth = '',
    this.placeOfBirth = '',
    this.latitude,
    this.longitude,
    this.username = '',
    this.gender = '',
    this.relationshipStatus = '',
    Set<String> interests = const <String>{},
    this.percent = 0.0,
    this.errorMessage,
  }) : goals = Set.unmodifiable(goals),
       interests = Set.unmodifiable(interests);

  int get totalPages => PersonalizationLayout.pages.length;
  bool get isFirstPage => currentPageIndex == 0;
  bool get isLastPage => currentPageIndex >= totalPages - 1;
  double get progress => (currentPageIndex + 1) / totalPages;

  NavigationState copyWith({
    int? currentPageIndex,
    NavigationStateStatus? status,
    Set<String>? goals,
    String? dateOfBirth,
    String? timeOfBirth,
    String? placeOfBirth,
    double? longitude,
    double? latitude,
    String? username,
    String? gender,
    String? relationshipStatus,
    Set<String>? interests,
    String? errorMessage,
    double? percent,
  }) {
    return NavigationState(
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
      status: status ?? this.status,
      goals: goals ?? this.goals,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      timeOfBirth: timeOfBirth ?? this.timeOfBirth,
      placeOfBirth: placeOfBirth ?? this.placeOfBirth,
      longitude: longitude ?? this.longitude,
      latitude: latitude ?? this.latitude,
      username: username ?? this.username,
      gender: gender ?? this.gender,
      relationshipStatus: relationshipStatus ?? this.relationshipStatus,
      interests: interests ?? this.interests,
      errorMessage: errorMessage ?? this.errorMessage,
      percent: percent ?? this.percent,
    );
  }

  @override
  List<Object?> get props => [
    currentPageIndex,
    status,
    goals,
    dateOfBirth,
    timeOfBirth,
    placeOfBirth,
    longitude,
    latitude,
    username,
    gender,
    relationshipStatus,
    interests,
    errorMessage,
    percent,
  ];
}
