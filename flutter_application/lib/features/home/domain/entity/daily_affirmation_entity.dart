import 'package:equatable/equatable.dart';

class DailyAffirmationEntity extends Equatable {
  final String affirmation;

  const DailyAffirmationEntity({required this.affirmation});

  @override
  List<Object?> get props => [affirmation];
}
