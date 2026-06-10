import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/ask_the_stars/domain/entity/ask_the_stars_entity.dart';
import 'package:flutter_application/features/ask_the_stars/domain/entity/ask_the_stars_response_entity.dart';
import 'package:flutter_application/features/ask_the_stars/domain/entity/history_entity.dart';

abstract class AskTheStarsRepository {
  Future<Either<Failure, AskTheStarsResponseEntity>> sendMessage(
    AskTheStarsEntity request,
  );
  Future<Either<Failure, List<HistoryEntity>>> getHistory();
}
