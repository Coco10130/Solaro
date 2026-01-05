import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/connect/domain/entity/check_compatibility_entity.dart';
import 'package:flutter_application/features/connect/presentation/widgets/connect_layout.dart';

enum ConnectNavigationStateStatus { initial, loading, success, failed }

class ConnectNavigationState extends Equatable {
  final int currentPageIndex;
  final ConnectNavigationStateStatus status;
  final String? errorMessage;
  final CheckCompatibilityEntity? entity;
  final bool isEditingPersonA;

  const ConnectNavigationState._({
    required this.currentPageIndex,
    required this.status,
    this.errorMessage,
    this.entity,
    required this.isEditingPersonA,
  });

  int get totalPages => ConnectLayout.pageHeaders.length;
  bool get isFirstPage => currentPageIndex == 0;
  bool get isLastPage => currentPageIndex >= totalPages - 1;
  double get progress => (currentPageIndex + 1) / totalPages;

  bool get isPersonAComplete =>
      entity?.personA.name != null &&
      entity?.personA.dateOfBirth != null &&
      entity?.personA.timeOfBirth != null &&
      entity?.personA.place != null;

  bool get isPersonBComplete =>
      entity?.personB.name != null &&
      entity?.personB.dateOfBirth != null &&
      entity?.personB.timeOfBirth != null &&
      entity?.personB.place != null;

  bool get bothComplete => isPersonAComplete && isPersonBComplete;

  factory ConnectNavigationState.initial() => const ConnectNavigationState._(
    currentPageIndex: 0,
    status: ConnectNavigationStateStatus.initial,
    isEditingPersonA: true,
  );

  ConnectNavigationState copyWith({
    int? currentPageIndex,
    ConnectNavigationStateStatus? status,
    String? errorMessage,
    CheckCompatibilityEntity? entity,
    bool? isEditingPersonA,
  }) {
    return ConnectNavigationState._(
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      entity: entity ?? this.entity,
      isEditingPersonA: isEditingPersonA ?? this.isEditingPersonA,
    );
  }

  @override
  List<Object?> get props => [
    currentPageIndex,
    status,
    errorMessage,
    entity,
    isEditingPersonA,
  ];
}
