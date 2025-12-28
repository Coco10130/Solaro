import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String? userId;
  final String? userName;
  final String? userImage;
  final String? fullName;
  final String? userEmail;

  const UserEntity({
    this.userId,
    this.userName,
    this.userImage,
    this.fullName,
    this.userEmail,
  });

  @override
  List<Object?> get props => [userId, userName, userImage, fullName, userEmail];
}
