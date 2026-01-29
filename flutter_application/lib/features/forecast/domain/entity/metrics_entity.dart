import 'package:equatable/equatable.dart';

class MetricsEntity extends Equatable {
  final String heading;
  final String value;

  const MetricsEntity({
    required this.heading,
    required this.value,
  });

  @override
  List<Object?> get props => [heading, value];
}
