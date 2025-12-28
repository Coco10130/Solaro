import 'package:equatable/equatable.dart';

import '../../widgets/personalization_layout.dart';

enum NavigationStateStatus { initial, loading, loaded, error }

class NavigationState extends Equatable {
  final int currentPageIndex;
  final NavigationStateStatus stateStatus;
  final Set<String> goals;

  NavigationState({
    this.currentPageIndex = 0,
    this.stateStatus = NavigationStateStatus.initial,
    Set<String> goals = const <String>{},
  }) : goals = Set.unmodifiable(goals);

  int get totalPages => PersonalizationLayout.pages.length;
  bool get isFirstPage => currentPageIndex == 0;
  bool get isLastPage => currentPageIndex >= totalPages - 1;
  double get progress => (currentPageIndex + 1) / totalPages;

  NavigationState copyWith({
    int? currentPageIndex,
    NavigationStateStatus? stateStatus,
    Set<String>? goals,
  }) {
    return NavigationState(
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
      stateStatus: stateStatus ?? this.stateStatus,
      goals: goals ?? this.goals,
    );
  }

  @override
  List<Object?> get props => [currentPageIndex, stateStatus, goals,];
}
