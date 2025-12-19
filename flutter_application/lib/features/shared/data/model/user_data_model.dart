import 'package:flutter_application/features/shared/domain/entities/user_entities.dart';

class UserDataModel {
  final int id;
  final String name;
  final String? image;
  final bool? status;

  UserDataModel({
    required this.id,
    required this.name,
    required this.image,
    required this.status,
  });

  UserEntities toEntity() {
    return UserEntities(id: id, name: name, image: image, status: status);
  }
}
