part of 'home_bloc.dart';

enum HomeStatus { initial, loading, success, error }

@immutable
class HomeState extends Equatable {
  final HomeStatus status;
  final NatalSummaryEntity? natalSummary;
  final List<PlanetaryHoursEntity>? planetaryHours;
  final String? errorMessage;

  const HomeState._({
    required this.status,
    this.natalSummary,
    this.planetaryHours,
    this.errorMessage,
  });

  factory HomeState.initial() => const HomeState._(status: HomeStatus.initial);

  HomeState copyWith({
    HomeStatus? status,
    NatalSummaryEntity? natalSummary,
    List<PlanetaryHoursEntity>? planetaryHours,
    String? errorMessage,
  }) {
    return HomeState._(
      status: status ?? this.status,
      natalSummary: natalSummary ?? this.natalSummary,
      planetaryHours: planetaryHours ?? this.planetaryHours,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    natalSummary,
    planetaryHours,
    errorMessage,
  ];
}
