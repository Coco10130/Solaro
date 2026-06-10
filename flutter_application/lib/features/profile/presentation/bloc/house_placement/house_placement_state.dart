import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/profile/domain/entity/house_placement_entity.dart';

enum HousePlacementStateStatus { initial, loading, success, error }

class HousePlacementState extends Equatable {
  final HousePlacementStateStatus status;
  final String? errorMessage;
  final List<HousePlacementEntity>? housePlacement;

  const HousePlacementState({
    this.status = HousePlacementStateStatus.initial,
    this.errorMessage,
    this.housePlacement,
  });

  HousePlacementState copyWith({
    HousePlacementStateStatus? status,
    String? errorMessage,
    List<HousePlacementEntity>? housePlacement,
  }) {
    return HousePlacementState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      housePlacement: housePlacement ?? this.housePlacement,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, housePlacement];
}
