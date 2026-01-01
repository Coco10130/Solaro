import 'package:dartz/dartz.dart';
import '../error/exceptions.dart';
import '../error/failure.dart';

Future<Either<Failure, T>> repoRequest<T>(Future<T> Function() request) async {
  try {
    final result = await request();
    return Right(result);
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
