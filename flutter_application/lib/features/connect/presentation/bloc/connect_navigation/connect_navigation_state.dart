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
  final String? personAImage;
  final String? personBImage;
  final bool isEditingPersonA;

  const ConnectNavigationState._({
    required this.currentPageIndex,
    required this.status,
    this.errorMessage,
    required this.personA,
    required this.personB,
    this.personAImage,
    this.personBImage,
    required this.isEditingPersonA,
  });

  int get totalPages => ConnectLayout.pageHeaders.length;
  bool get isFirstPage => currentPageIndex == 0;
  bool get isLastPage => currentPageIndex >= totalPages - 1;
  double get progress => (currentPageIndex + 1) / totalPages;

  bool get isPersonAComplete =>
      personA.name != null &&
      personA.dateOfBirth != null &&
      personA.timeOfBirth != null &&
      personA.place != null;

  bool get isPersonBComplete =>
      personB.name != null &&
      personB.dateOfBirth != null &&
      personB.timeOfBirth != null &&
      personB.place != null;

  bool get bothComplete => isPersonAComplete && isPersonBComplete;

  factory ConnectNavigationState.initial() => const ConnectNavigationState._(
    currentPageIndex: 0,
    status: ConnectNavigationStateStatus.initial,
    personA: PersonEntity(),
    personB: PersonEntity(),
    isEditingPersonA: true,
  );

  ConnectNavigationState copyWith({
    int? currentPageIndex,
    ConnectNavigationStateStatus? status,
    String? errorMessage,
    PersonEntity? personA,
    PersonEntity? personB,
    String? personAImage,
    String? personBImage,
    bool? isEditingPersonA,
  }) {
    return ConnectNavigationState._(
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      personA: personA ?? this.personA,
      personB: personB ?? this.personB,
      personAImage: personAImage ?? this.personAImage,
      personBImage: personBImage ?? this.personBImage,
      isEditingPersonA: isEditingPersonA ?? this.isEditingPersonA,
    );
  }

  @override
  List<Object?> get props => [
    currentPageIndex,
    status,
    errorMessage,
    personA,
    personB,
    personAImage,
    personBImage,
    isEditingPersonA,
  ];
}
