import 'package:equatable/equatable.dart';

import '../../../domain/entity/compatibility_insights_entity.dart';

enum CompatibilityInsightsStateStatus { initial, loading, success, failure }

class CompatibilityInsightsState extends Equatable {
  final CompatibilityInsightsStateStatus status;
  final String? errorMessage;
  final CompatibilityInsightsEntity? compatibilityInsightsEntity;

  const CompatibilityInsightsState({
    this.status = CompatibilityInsightsStateStatus.initial,
    this.errorMessage,
    this.compatibilityInsightsEntity,
  });

  CompatibilityInsightsState copyWith({
    CompatibilityInsightsStateStatus? status,
    String? errorMessage,
    CompatibilityInsightsEntity? compatibilityInsightsEntity,
  }) {
    return CompatibilityInsightsState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      compatibilityInsightsEntity:
          compatibilityInsightsEntity ?? this.compatibilityInsightsEntity,
    );
  }

  @override
  List<Object?> get props => [
    status,
    errorMessage,
    compatibilityInsightsEntity,
  ];
}
