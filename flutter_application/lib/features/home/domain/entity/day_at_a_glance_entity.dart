import 'package:equatable/equatable.dart';

class DayAtAGlanceEntity extends Equatable {
  final String love;
  final String work;
  final String self;

  const DayAtAGlanceEntity({
    required this.love,
    required this.work,
    required this.self,
  });

  @override
  List<Object?> get props => [love, work, self];
}
