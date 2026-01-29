import 'package:equatable/equatable.dart';

class ChartsEntity extends Equatable {
  final String heading;
  final String subheading;

  const ChartsEntity({required this.heading, required this.subheading});

  @override
  List<Object?> get props => [heading, subheading];
}
