import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/storage/secure_storage.dart';
import 'package:flutter_application/features/personalization/domain/entities/create_account_request_entity.dart';
import 'package:flutter_application/features/personalization/domain/repositories/personalization_repository.dart';
import 'package:flutter_application/features/shared/domain/entities/auth_response_entity.dart';

class PersonalizationUseCases {
  final PersonalizationRepository personalizationRepository;
  final SecureStorage secureStorage;

  PersonalizationUseCases({
    required this.personalizationRepository,
    required this.secureStorage,
  });

  Future<Either<Failure, AuthResponseEntity>> googleRegister() {
    return personalizationRepository.googleRegister();
  }

  Future<Either<Failure, void>> createAccount(
    CreateAccountRequestEntity request,
  ) {
    return personalizationRepository.createAccount(request);
  }

  Future<void> saveAuthToken(AuthResponseEntity authResponse) async {
    await secureStorage.saveAuthData(
      token: authResponse.token,
      userJson: authResponse.user.toJson(),
    );
  }
}
