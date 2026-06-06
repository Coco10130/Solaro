import '../../domain/entity/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.fullName,
    required super.userName,
    required super.email,
    super.userImage,
    required super.userDetails,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'],
      fullName: json['full_name'],
      userName: json['user_name'],
      email: json['email'],
      userImage: json['user_image'],
      userDetails: json['user_details'] != null
          ? UserDetailsModel.fromJson(json['user_details'])
          : null,
    );
  }
}

class UserDetailsModel extends UserDetailsEntity {
  const UserDetailsModel({
    required super.birthDate,
    required super.gender,
    required super.relationshipStatus,
    required super.birthPlace,
    required super.zodiacSign,
    required super.subscriptionTier,
    required super.subscriptionStatus,
  });

  factory UserDetailsModel.fromJson(Map<String, dynamic> json) {
    return UserDetailsModel(
      birthDate: json['birth_date'],
      gender: json['gender'],
      relationshipStatus: json['relationship_status'],
      birthPlace: BirthPlaceModel.fromJson(json['birth_place']),
      zodiacSign: json['zodiac_sign'],
      subscriptionTier: json['subscription_tier'],
      subscriptionStatus: json['subscription_status'],
    );
  }
}

class BirthPlaceModel extends BirthPlaceEntity {
  const BirthPlaceModel({
    required super.name,
    required super.lat,
    required super.lon,
    required super.timezone,
  });

  factory BirthPlaceModel.fromJson(Map<String, dynamic> json) {
    return BirthPlaceModel(
      name: json['name'],
      lat: json['lat'],
      lon: json['lon'],
      timezone: json['timezone'],
    );
  }
}
