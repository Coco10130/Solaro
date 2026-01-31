import 'package:dartz/dartz.dart';
import 'package:flutter_application/core/error/failure.dart';

import '../entity/user_details_entity.dart';

abstract class PersonalizationRepository {
  Future<Either<Failure, void>> createUserDetails(
    UserDetailsEntity request,
  );
}
