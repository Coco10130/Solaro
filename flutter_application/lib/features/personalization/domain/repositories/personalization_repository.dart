import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/shared/domain/entities/token_entity.dart';

abstract class PersonalizationRepository {
  Future<Either<Failure, TokenEntity>> googleRegister();
  Future<void> saveToken(TokenEntity token);
}
