import 'package:equatable/equatable.dart';

class AspectsEntity extends Equatable {
  final String heading;
  final String subHeading;
  final String status;

  const AspectsEntity({
    required this.heading,
    required this.subHeading,
    required this.status,
  });

  @override
  List<Object?> get props => [heading, subHeading, status];
}
