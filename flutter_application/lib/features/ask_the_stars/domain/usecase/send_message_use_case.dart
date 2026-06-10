import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/usecase/usecase.dart';
import 'package:flutter_application/features/ask_the_stars/domain/entity/ask_the_stars_entity.dart';
import 'package:flutter_application/features/ask_the_stars/domain/entity/ask_the_stars_response_entity.dart';
import 'package:flutter_application/features/ask_the_stars/domain/repository/ask_the_stars_repository.dart';

class SendMessageUseCase
    extends UseCase<AskTheStarsResponseEntity, AskTheStarsEntity> {
  final AskTheStarsRepository _askTheStarsRepository;

  SendMessageUseCase(this._askTheStarsRepository);

  @override
  Future<Either<Failure, AskTheStarsResponseEntity>> call({
    required AskTheStarsEntity params,
  }) {
    return _askTheStarsRepository.sendMessage(params);
  }
}
