import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/exceptions.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_application/features/home/data/datasources/home_remote_datasource.dart';
import 'package:flutter_application/features/home/domain/entities/cosmic_insight_entity.dart';
import 'package:flutter_application/features/home/domain/entities/cosmic_tips_entity.dart';
import 'package:flutter_application/features/home/domain/entities/daily_guidance_entity.dart';
import 'package:flutter_application/features/home/domain/entities/elemental_insight_entity.dart';
import 'package:flutter_application/features/home/domain/entities/lunar_info_entity.dart';
import 'package:flutter_application/features/home/domain/entities/natal_summary_entity.dart';
import 'package:flutter_application/features/home/domain/entities/planetaryEntities/planetary_hours_info_entity.dart';
import 'package:flutter_application/features/home/domain/repositories/home_repository.dart';
import 'package:flutter_application/features/home/domain/entities/planetaryEntities/planetary_hours_entity.dart';

import '../../../auth/domain/entities/user_entities.dart';

class HomeRepositoryImpl extends HomeRepository {
  final HomeRemoteDatasource homeRemoteDatasource;
  final AuthRepository authRepository;

  HomeRepositoryImpl({
    required this.homeRemoteDatasource,
    required this.authRepository,
  });

  @override
  Future<Either<Failure, NatalSummaryEntity>> getNatalSummary() async {
    try {
      final model = await homeRemoteDatasource.getNatalSummary();

      return Right(model);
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

  @override
  Future<Either<Failure, List<PlanetaryHoursEntity>>>
  fetchPlanetaryHours() async {
    try {
      final model = await homeRemoteDatasource.fetchPlanetaryHours();

      return Right(model);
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

  @override
  Future<Either<Failure, ElementalInsightEntity>> fetchElementalInsight(
    int timezone,
  ) async {
    try {
      final model = await homeRemoteDatasource.fetchElementalInsight(timezone);

      return Right(model);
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

  @override
  Future<Either<Failure, DailyGuidanceEntity>> fetchDailyGuidance(
    int timezone,
  ) async {
    try {
      final model = await homeRemoteDatasource.fetchDailyGuidance(timezone);

      return Right(model);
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

  @override
  Future<Either<Failure, CosmicInsightEntity>> fetchCosmicInsight(
    int timezone,
  ) async {
    try {
      final model = await homeRemoteDatasource.fetchCosmicInsight(timezone);

      return Right(model);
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

  @override
  Future<Either<Failure, LunarInfoEntity>> fetchLunarInfo(int timezone) async {
    try {
      final model = await homeRemoteDatasource.fetchLunarInfo(timezone);

      return Right(model);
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

  // @override
  // Future<UserEntities?> getCachedUser() {
  //   return authRepository.getCachedUser();
  // }

  @override
  Future<Either<Failure, PlanetaryHoursInfoEntity>> fetchPlanetaryHoursInfo(
    String planet,
  ) async {
    try {
      final model = await homeRemoteDatasource.fetchPlanetaryHoursInfo(planet);
      return Right(model);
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

  @override
  Future<Either<Failure, List<CosmicTipsEntity>>> fetchCosmicTips(
    int timezone,
  ) async {
    try {
      final model = await homeRemoteDatasource.fetchCosmicTips(timezone);

      return Right(model);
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

  @override
  Future<Either<Failure, UserEntities>> getUserProfile() async {
    try {
      final model = await homeRemoteDatasource.getUserProfile();

      return Right(model);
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
