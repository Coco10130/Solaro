import 'package:flutter_application/features/connect/domain/entity/check_compatibility_entity.dart';

abstract class CheckCompatibilityEvent {}

class CheckCompatibility extends CheckCompatibilityEvent {
  final CheckCompatibilityEntity entity;

  CheckCompatibility({required this.entity});
}
