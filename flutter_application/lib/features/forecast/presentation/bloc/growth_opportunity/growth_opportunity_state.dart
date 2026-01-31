import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/forecast/domain/entity/growth_opportunity_entity.dart';

enum GrowthOpportunityStateStatus { initial, loading, success, error }

class GrowthOpportunityState extends Equatable {
  final GrowthOpportunityStateStatus status;
  final String? errorMessage;
  final GrowthOpportunityEntity? growthOpportunity;

  const GrowthOpportunityState({
    this.status = GrowthOpportunityStateStatus.initial,
    this.errorMessage,
    this.growthOpportunity,
  });

  GrowthOpportunityState copyWith({
    GrowthOpportunityStateStatus? status,
    String? errorMessage,
    GrowthOpportunityEntity? growthOpportunity,
  }) {
    return GrowthOpportunityState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      growthOpportunity: growthOpportunity ?? this.growthOpportunity,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, growthOpportunity];
}
