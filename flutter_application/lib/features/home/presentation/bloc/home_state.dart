<<<<<<< HEAD
part of 'home_bloc.dart';

enum HomeStatus { initial, loading, success, error }

@immutable
class HomeState extends Equatable {
  final HomeStatus status;
  final NatalSummaryEntity? natalSummary;
=======
import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/home/domain/entities/natal_summary_entity.dart';

enum HomeStateStatus { initial, loading, success, failed }

class HomeState extends Equatable {
  final HomeStateStatus status;
  final NatalSummaryEntity? natalSummaryEntity;
>>>>>>> 65abf4590d98b7a4d87f2d8e3cc4da2aa1ef60da
  final String? errorMessage;

  const HomeState._({
    required this.status,
<<<<<<< HEAD
    this.natalSummary,
    this.errorMessage,
  });

  factory HomeState.initial() => const HomeState._(status: HomeStatus.initial);

  HomeState copyWith({
    HomeStatus? status,
    NatalSummaryEntity? natalSummary,
=======
    this.natalSummaryEntity,
    this.errorMessage,
  });

  factory HomeState.initial() =>
      const HomeState._(status: HomeStateStatus.initial);

  HomeState copyWith({
    HomeStateStatus? status,
    NatalSummaryEntity? natalSummaryEntity,
>>>>>>> 65abf4590d98b7a4d87f2d8e3cc4da2aa1ef60da
    String? errorMessage,
  }) {
    return HomeState._(
      status: status ?? this.status,
<<<<<<< HEAD
      natalSummary: natalSummary ?? this.natalSummary,
=======
      natalSummaryEntity: natalSummaryEntity ?? this.natalSummaryEntity,
>>>>>>> 65abf4590d98b7a4d87f2d8e3cc4da2aa1ef60da
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
<<<<<<< HEAD
  List<Object?> get props => [status, natalSummary, errorMessage];
=======
  List<Object?> get props => [status, natalSummaryEntity, errorMessage];
>>>>>>> 65abf4590d98b7a4d87f2d8e3cc4da2aa1ef60da
}
