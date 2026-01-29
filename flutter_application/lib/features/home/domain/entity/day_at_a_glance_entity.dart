import 'package:equatable/equatable.dart';

class DayAtAGlanceEntity extends Equatable {
  final String status;
  final String heading;
  final String subheading;

  const DayAtAGlanceEntity({
    required this.status,
    required this.heading,
    required this.subheading,
  });

  @override
  List<Object?> get props => [status, heading, subheading];
}
