import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/home/domain/entity/natal_summary_entity.dart';

enum HomeStateStatus { initial, loading, success, failed }

class HomeState extends Equatable {
  final HomeStateStatus status;
  final String? errorMessage;

  final NatalSummaryEntity? natalSummaryEntity;

  const HomeState({
    this.status = HomeStateStatus.initial,
    this.errorMessage,
    this.natalSummaryEntity,
  });

  HomeState copyWith({
    HomeStateStatus? status,
    String? errorMessage,
    NatalSummaryEntity? natalSummaryEntity,
  }) {
    return HomeState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      natalSummaryEntity: natalSummaryEntity ?? this.natalSummaryEntity,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, natalSummaryEntity];
}
