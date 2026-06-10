import 'package:equatable/equatable.dart';

class AuthSessionEntity extends Equatable {
  final String? accessToken;

  const AuthSessionEntity({required this.accessToken});

  @override
  List<Object?> get props => [accessToken];
}
