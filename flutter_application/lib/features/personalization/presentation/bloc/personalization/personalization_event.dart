import 'package:flutter_application/features/personalization/domain/entity/personalization_entity.dart';

abstract class PersonalizationEvent {}

class CreateUserInfoEvent extends PersonalizationEvent {
  final PersonalizationEntity request;

  CreateUserInfoEvent({required this.request});
}
