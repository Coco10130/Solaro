import 'package:equatable/equatable.dart';

class RegisterUserEntity extends Equatable {
  final String fullName;
  final String email;
  final String password;
  final String confirmPassword;

  const RegisterUserEntity({
    required this.fullName,
    required this.email,
    required this.password,
    required this.confirmPassword,
  });

  @override
  List<Object?> get props => [fullName, email, password, confirmPassword];
}
