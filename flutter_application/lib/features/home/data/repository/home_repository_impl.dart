import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/exceptions.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/home/data/datasource/remote/home_remote_datasource.dart';
import 'package:flutter_application/features/home/data/model/cosmic_tips_model.dart';
import 'package:flutter_application/features/home/data/model/daily_status_model.dart';
import 'package:flutter_application/features/home/data/model/natal_summary_model.dart';
import 'package:flutter_application/features/home/domain/repository/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDatasource homeRemoteDatasource;

  HomeRepositoryImpl({required this.homeRemoteDatasource});

  @override
  Future<Either<Failure, NatalSummaryModel>> getNatalSummary() async {
    try {
      final response = await homeRemoteDatasource.getNatalSummary();
      return Right(response);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, LunarInfoModel>> getDailyStatus(int timezone) async {
    try {
      final response = await homeRemoteDatasource.getDailyStatus(timezone);
      return Right(response);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CosmicTipsModel>>> getCosmicTips(
    int timezone,
  ) async {
    try {
      final response = await homeRemoteDatasource.getCosmicTips(timezone);
      return Right(response);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(e.message));
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(e.message));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
