import 'package:equatable/equatable.dart';

enum PersonalizationStateStatus { initial, loading, success, failed }

class PersonalizationState extends Equatable {
  final PersonalizationStateStatus? status;
  final String? errorMessage;

  const PersonalizationState({this.status, this.errorMessage});

  PersonalizationState copyWith({
    PersonalizationStateStatus? status,
    String? errorMessage,
  }) {
    return PersonalizationState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage];
}
