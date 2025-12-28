import 'package:flutter_application/features/auth/data/model/user_model.dart';
import 'package:objectbox/objectbox.dart';

import '../../domain/entity/user_entity.dart';

@Entity()
class UserObjectBox {
  @Id()
  int id = 0;

  @Unique()
  String? userId;
  String? userName;
  String? userImage;
  String? fullName;
  String? email;

  UserObjectBox({
    this.userId,
    this.userName,
    this.userImage,
    this.fullName,
    this.email,
  });

  factory UserObjectBox.fromModel(UserModel user) {
    return UserObjectBox(
      userId: user.userId,
      userName: user.userName,
      userImage: user.userImage,
      fullName: user.fullName,
      email: user.userEmail,
    );
  }

  UserModel toModel() => UserModel(
    id: userId,
    user_name: userName,
    user_image: userImage,
    full_name: fullName,
    email: email,
  );

  UserEntity toEntity() => UserEntity(
    userId: userId,
    userName: userName,
    fullName: fullName,
    userEmail: email,
  );
}
