import 'package:equatable/equatable.dart';

class DayAtAGlanceEntity extends Equatable {
  final DayAtAGlanceItemEntity love;
  final DayAtAGlanceItemEntity work;
  final DayAtAGlanceItemEntity self;

  const DayAtAGlanceEntity({
    required this.love,
    required this.work,
    required this.self,
  });

  @override
  List<Object?> get props => [love, work, self];
}

class DayAtAGlanceItemEntity extends Equatable {
  final String heading;
  final String description;

  const DayAtAGlanceItemEntity({
    required this.heading,
    required this.description,
  });

  @override
  List<Object?> get props => [heading, description];
}
