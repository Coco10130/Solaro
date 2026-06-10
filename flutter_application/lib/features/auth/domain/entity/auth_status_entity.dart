import 'package:equatable/equatable.dart';

class AuthStatusEntity extends Equatable {
  final bool isAuthenticated;
  final bool hasUserData;

  const AuthStatusEntity({
    required this.isAuthenticated,
    required this.hasUserData,
  });

  @override
  List<Object?> get props => [isAuthenticated, hasUserData];
}
