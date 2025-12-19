import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/home/domain/entities/natal_summary_entity.dart';

enum HomeStateStatus { initial, loading, success, failed }

class HomeState extends Equatable {
  final HomeStateStatus status;
  final NatalSummaryEntity? natalSummaryEntity;
  final String? errorMessage;

  const HomeState._({
    required this.status,
    this.natalSummaryEntity,
    this.errorMessage,
  });

  factory HomeState.initial() =>
      const HomeState._(status: HomeStateStatus.initial);

  HomeState copyWith({
    HomeStateStatus? status,
    NatalSummaryEntity? natalSummaryEntity,
    String? errorMessage,
  }) {
    return HomeState._(
      status: status ?? this.status,
      natalSummaryEntity: natalSummaryEntity ?? this.natalSummaryEntity,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, natalSummaryEntity, errorMessage];
}
