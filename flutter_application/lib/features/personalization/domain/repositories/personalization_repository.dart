import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/entities/token_entity.dart';
import 'package:flutter_application/core/error/failure.dart';

abstract class PersonalizationRepository {
  Future<Either<Failure, TokenEntity>> googleRegister();
  Future<void> saveToken(TokenEntity token);
}
