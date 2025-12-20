<<<<<<< HEAD
import 'dart:math';

import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/exceptions.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/home/data/datasources/home_remote_datasource.dart';
import 'package:flutter_application/features/home/domain/repositories/home_repository.dart';
import 'package:flutter_application/features/shared/domain/entities/natal_summary_entity.dart';

class HomeRepositoryImpl extends HomeRepository {
=======
import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/exceptions.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/home/data/datasource/home_remote_datasource.dart';
import 'package:flutter_application/features/home/domain/entities/natal_summary_entity.dart';
import 'package:flutter_application/features/home/domain/repositories/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
>>>>>>> 65abf4590d98b7a4d87f2d8e3cc4da2aa1ef60da
  final HomeRemoteDatasource homeRemoteDatasource;

  HomeRepositoryImpl({required this.homeRemoteDatasource});

  @override
  Future<Either<Failure, NatalSummaryEntity>> getNatalSummary() async {
    try {
      final model = await homeRemoteDatasource.getNatalSummary();
<<<<<<< HEAD

      return Right(model);
=======
      final entity = model.toEntity();
      return Right(entity);
>>>>>>> 65abf4590d98b7a4d87f2d8e3cc4da2aa1ef60da
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: ${e.toString()}'));
    }
  }
}
