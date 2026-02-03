import 'package:equatable/equatable.dart';

class NatalChartResponseEntity extends Equatable {
  final LabelEntity label;
  final BigThreeEntity bigThree;

  const NatalChartResponseEntity({required this.label, required this.bigThree});

  @override
  List<Object?> get props => [label, bigThree];
}

class LabelEntity extends Equatable {
  final String sunSign;
  final String dominantElement;

  const LabelEntity({required this.sunSign, required this.dominantElement});

  @override
  List<Object?> get props => [sunSign, dominantElement];
}

class BigThreeEntity extends Equatable {
  final String sun;
  final String moon;
  final String rising;

  const BigThreeEntity({
    required this.sun,
    required this.moon,
    required this.rising,
  });

  @override
  List<Object?> get props => [sun, moon, rising];
}
