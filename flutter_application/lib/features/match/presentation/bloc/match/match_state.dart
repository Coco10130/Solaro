import 'package:equatable/equatable.dart';

enum MatchStateStatus { initial, loading, success, failure }

class MatchState extends Equatable {
  final MatchStateStatus status;
  final String? errorMessage;

  const MatchState({this.status = MatchStateStatus.initial, this.errorMessage});

  MatchState copyWith({MatchStateStatus? status, String? errorMessage}) {
    return MatchState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage];
}
