import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/personalization/domain/entities/create_account_request_entity.dart';
import 'package:flutter_application/features/personalization/domain/repositories/personalization_repository.dart';
import 'package:flutter_application/features/shared/domain/entities/auth_response_entity.dart';

class PersonalizationUseCases {
  final PersonalizationRepository personalizationRepository;

  PersonalizationUseCases({required this.personalizationRepository});

  Future<Either<Failure, AuthResponseEntity>> googleRegister() {
    return personalizationRepository.googleRegister();
  }

  Future<Either<Failure, void>> createAccount(
    CreateAccountRequestEntity request,
  ) {
    return personalizationRepository.createAccount(request);
  }
}
