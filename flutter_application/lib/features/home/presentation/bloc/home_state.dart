part of 'home_bloc.dart';

enum HomeStatus { initial, loading, success, error }

@immutable
class HomeState extends Equatable {
  final HomeStatus status;
  final NatalSummaryEntity? natalSummary;
  final String? errorMessage;

  const HomeState._({
    required this.status,
    this.natalSummary,
    this.errorMessage,
  });

  factory HomeState.initial() => const HomeState._(status: HomeStatus.initial);

  HomeState copyWith({
    HomeStatus? status,
    NatalSummaryEntity? natalSummary,
    String? errorMessage,
  }) {
    return HomeState._(
      status: status ?? this.status,
      natalSummary: natalSummary ?? this.natalSummary,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, natalSummary, errorMessage];
}
