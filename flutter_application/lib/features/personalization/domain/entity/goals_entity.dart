import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class GoalsEntity extends Equatable {
  final IconData icon;
  final String interest;
  final String goals;
  final MaterialColor color;

  const GoalsEntity({
    required this.icon,
    required this.interest,
    required this.goals,
    required this.color,
  });

  @override
  List<Object?> get props => [icon, interest, goals, color];
}
