import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/connect/presentation/widgets/connect_layout.dart';

enum PagesNavigationStateStatus { initial, loading, success, failed }

class PagesNavigationState extends Equatable {
  final int currentPageIndex;
  final PagesNavigationStateStatus status;
  final String? errorMessage;

  const PagesNavigationState._({
    required this.currentPageIndex,
    required this.status,
    this.errorMessage,
  });

  int get totalPages => ConnectLayout.pages.length;
  bool get isFirstPage => currentPageIndex == 0;
  bool get isLastPage => currentPageIndex >= totalPages - 1;
  double get progress => (currentPageIndex + 1) / totalPages;

  factory PagesNavigationState.initial() => const PagesNavigationState._(
    currentPageIndex: 0,
    status: PagesNavigationStateStatus.initial,
  );

  PagesNavigationState copyWith({
    int? currentPageIndex,
    PagesNavigationStateStatus? status,
    String? errorMessage,
  }) {
    return PagesNavigationState._(
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [currentPageIndex, status, errorMessage];
}
