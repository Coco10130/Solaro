import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/connect/domain/entity/person_entity.dart';
import 'package:flutter_application/features/connect/presentation/widgets/connect_layout.dart';

enum ConnectNavigationStateStatus { initial, loading, success, failed }

class ConnectNavigationState extends Equatable {
  final int currentPageIndex;
  final ConnectNavigationStateStatus status;
  final String? errorMessage;
  final PersonEntity personA;
  final PersonEntity personB;

  const ConnectNavigationState._({
    required this.currentPageIndex,
    required this.status,
    this.errorMessage,
    required this.personA,
    required this.personB,
  });

  int get totalPages => ConnectLayout.pageHeaders.length;
  bool get isFirstPage => currentPageIndex == 0;
  bool get isLastPage => currentPageIndex >= totalPages - 1;
  double get progress => (currentPageIndex + 1) / totalPages;

  bool get isPersonAComplete => personA.picture != null;
  // personA.name != null &&
  // personA.dateOfBirth != null &&
  // personA.timeOfBirth != null &&
  // personA.latitude != null;

  bool get isPersonBComplete => personB.picture != null;

  bool get bothComplete => isPersonAComplete && isPersonBComplete;

  factory ConnectNavigationState.initial() => const ConnectNavigationState._(
    currentPageIndex: 0,
    status: ConnectNavigationStateStatus.initial,
    personA: PersonEntity(),
    personB: PersonEntity(),
  );

  ConnectNavigationState copyWith({
    int? currentPageIndex,
    ConnectNavigationStateStatus? status,
    String? errorMessage,
    PersonEntity? personA,
    PersonEntity? personB,
  }) {
    return ConnectNavigationState._(
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      personA: personA ?? this.personA,
      personB: personB ?? this.personB,
    );
  }

  @override
  List<Object?> get props => [
    currentPageIndex,
    status,
    errorMessage,
    personA,
    personB,
  ];
}
