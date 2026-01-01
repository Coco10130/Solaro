import 'package:equatable/equatable.dart';

class ElementalBalanceEntity extends Equatable {
  final String element;
  final String color;
  final int percent;

  const ElementalBalanceEntity({
    required this.element,
    required this.color,
    required this.percent,
  });

  factory ElementalBalanceEntity.fallback() {
    return ElementalBalanceEntity(
      element: "Loading",
      color: "#E5E7EB",
      percent: 0,
    );
  }

  @override
  List<Object?> get props => [element, color, percent];
}
