import 'package:equatable/equatable.dart';
import 'package:flutter_application/features/auth/domain/entity/user_details_entity.dart';

class UserEntity extends Equatable {
  final String? userId;
  final String? userName;
  final String? userImage;
  final String? fullName;
  final String? userEmail;
  final UserDetailsEntity? userDetails;

  const UserEntity({
    this.userId,
    this.userName,
    this.userImage,
    this.fullName,
    this.userEmail,
    this.userDetails,
  });

  @override
  List<Object?> get props => [
    userId,
    userName,
    userImage,
    fullName,
    userEmail,
    userDetails,
  ];
}
