import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';
import 'package:flutter_application/core/utils/repository_request.dart';
import 'package:flutter_application/features/profile/data/datasource/remote/saved_compatibility_remote_data_source.dart';
import 'package:flutter_application/features/profile/data/model/saved_compatibility_model.dart';
import 'package:flutter_application/features/profile/domain/repository/saved_compatibility_repository.dart';

class SavedCompatibilityRepositoryImpl implements SavedCompatibilityRepository {
  final SavedCompatibilityRemoteDataSource savedCompatibilityRemoteDataSource;

  SavedCompatibilityRepositoryImpl({
    required this.savedCompatibilityRemoteDataSource,
  });

  @override
  Future<Either<Failure, List<SavedCompatibilityModel>>>
  getSaveCompatibility() {
    return repoRequest(
      () => savedCompatibilityRemoteDataSource.getSaveCompatibility(),
    );
  }
}
