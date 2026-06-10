import 'package:equatable/equatable.dart';

class TodaysFocusEntity extends Equatable {
  final String heading;
  final String horoscope;
  final List<String> tags;

  const TodaysFocusEntity({
    required this.heading,
    required this.horoscope,
    required this.tags,
  });

  @override
  List<Object?> get props => [heading, horoscope, tags];
}
