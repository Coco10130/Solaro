import 'package:equatable/equatable.dart';

class ElementalBalanceEntity extends Equatable {
  final int air;
  final int earth;
  final int fire;
  final int water;

  const ElementalBalanceEntity({
    required this.air,
    required this.earth,
    required this.fire,
    required this.water,
  });

  @override
  List<Object?> get props => [air, earth, fire, water];
}
