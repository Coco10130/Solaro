import 'package:flutter_application/features/auth/data/model/user_model.dart';
import 'package:objectbox/objectbox.dart';

import '../../domain/entity/user_entity.dart';
import 'birth_place_model.dart';
import 'user_details_model.dart';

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

  // User Details fields
  String? birthDate;
  String? gender;
  String? relationshipStatus;
  String? contactNumber;
  String? zodiacSign;

  // Birth Place fields (flattened)
  String? birthPlaceName;
  double? birthPlaceLatitude;
  double? birthPlaceLongitude;
  String? birthPlaceTimezone;

  UserObjectBox({
    this.userId,
    this.userName,
    this.userImage,
    this.fullName,
    this.email,
    this.birthDate,
    this.gender,
    this.relationshipStatus,
    this.contactNumber,
    this.zodiacSign,
    this.birthPlaceName,
    this.birthPlaceLatitude,
    this.birthPlaceLongitude,
    this.birthPlaceTimezone,
  });

  factory UserObjectBox.fromModel(UserModel user) {
    return UserObjectBox(
      userId: user.userId,
      userName: user.userName,
      userImage: user.userImage,
      fullName: user.fullName,
      email: user.userEmail,
      birthDate: user.userDetails?.birthDate,
      gender: user.userDetails?.gender,
      relationshipStatus: user.userDetails?.relationshipStatus,
      contactNumber: user.userDetails?.contactNumber,
      zodiacSign: user.userDetails?.zodiacSign,
      birthPlaceName: user.userDetails?.birthPlace?.nameOfPlace,
      birthPlaceLatitude: user.userDetails?.birthPlace?.latitude,
      birthPlaceLongitude: user.userDetails?.birthPlace?.longitude,
      birthPlaceTimezone: user.userDetails?.birthPlace?.localTimezone,
    );
  }

  UserModel toModel() => UserModel(
    id: userId,
    user_name: userName,
    user_image: userImage,
    full_name: fullName,
    email: email,
    user_details: birthDate != null && gender != null
        ? UserDetailsModel(
            birth_date: birthDate,
            gender: gender,
            relationship_status: relationshipStatus,
            contact: contactNumber,
            zodiac_sign: zodiacSign,
            birth_place: birthPlaceName != null
                ? BirthPlaceModel(
                    lat: birthPlaceLatitude,
                    lon: birthPlaceLongitude,
                    timezone: birthPlaceTimezone,
                  )
                : null,
          )
        : null,
  );
}
