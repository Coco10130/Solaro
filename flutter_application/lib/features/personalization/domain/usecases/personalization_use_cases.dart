import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/entities/token_entity.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/personalization/domain/repositories/personalization_repository.dart';

class PersonalizationUseCases {
  final PersonalizationRepository personalizationRepository;

  PersonalizationUseCases({required this.personalizationRepository});

  Future<Either<Failure, TokenEntity>> googleRegister() {
    return personalizationRepository.googleRegister();
  }
}
