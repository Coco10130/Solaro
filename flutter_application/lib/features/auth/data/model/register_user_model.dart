import '../../domain/entity/register_user_entity.dart';

class RegisterModel extends RegisterUserEntity {
  const RegisterModel({
    required super.fullName,
    required super.email,
    required super.password,
    required super.confirmPassword,
  });

  factory RegisterModel.fromEntity(RegisterUserEntity entity) {
    return RegisterModel(
      fullName: entity.fullName,
      email: entity.email,
      password: entity.password,
      confirmPassword: entity.confirmPassword,
    );
  }
}
