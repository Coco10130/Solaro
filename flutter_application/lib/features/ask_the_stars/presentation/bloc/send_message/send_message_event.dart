import 'package:flutter_application/features/ask_the_stars/domain/entity/ask_the_stars_entity.dart';

abstract class SendMessageEvent {}

class AskEvent extends SendMessageEvent {
  final AskTheStarsEntity request;

  AskEvent({required this.request});
}
