import 'package:flutter_application/features/personalization/domain/entity/user_details_entity.dart';

abstract class CreateUserDetailsEvent {}

class ShowUserDataEvent extends CreateUserDetailsEvent {
  final UserDetailsEntity userDetails;

  ShowUserDataEvent({required this.userDetails});
}
