import 'package:objectbox/objectbox.dart';

@Entity()
class UserCacheEntity {
  @Id()
  int id = 0;

  String userId;
  String fullName;
  String? userName;
  String email;
  String? userImage;
  bool hasUserDetails;

  UserCacheEntity({
    this.id = 0,
    required this.userId,
    required this.fullName,
    required this.userName,
    required this.email,
    required this.userImage,
    required this.hasUserDetails,
  });
}
