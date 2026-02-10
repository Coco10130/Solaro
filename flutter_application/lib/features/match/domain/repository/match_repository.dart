import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/match/domain/entity/match_entity.dart';
import 'package:flutter_application/features/match/domain/entity/match_response_entity.dart';

abstract class MatchRepository {
  Future<Either<Failure, MatchResponseEntity>> postMatch(
    MatchEntity matchEntity,
  );
  Future<Either<Failure, void>> saveMatch(String id);
}
