import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/personalization/domain/entities/create_account_request_entity.dart';
import 'package:flutter_application/features/shared/domain/entities/auth_response_entity.dart';

abstract class PersonalizationRepository {
  Future<Either<Failure, AuthResponseEntity>> googleRegister();
  Future<void> saveToken(AuthResponseEntity token);
  Future<Either<Failure, void>> createAccount(
    CreateAccountRequestEntity request,
  );
}
