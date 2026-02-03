import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/profile/domain/entity/elemental_balance_entity.dart';

enum ElementalBalanceStateStatus { initial, loading, success, failure }

class ElementalBalanceState extends Equatable {
  final ElementalBalanceStateStatus status;
  final String? errorMessage;
  final ElementalBalanceEntity? elementalBalance;

  const ElementalBalanceState({
    this.status = ElementalBalanceStateStatus.initial,
    this.errorMessage,
    this.elementalBalance,
  });

  ElementalBalanceState copyWith({
    ElementalBalanceStateStatus? status,
    String? errorMessage,
    ElementalBalanceEntity? elementalBalance,
  }) {
    return ElementalBalanceState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      elementalBalance: elementalBalance ?? this.elementalBalance,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, elementalBalance];
}
