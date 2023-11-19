import 'dart:developer';

import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/services/registration_service/registration_api_service.dart';
import 'package:bluster_mobile/core/network/utils/either.dart';
import 'package:bluster_mobile/core/network/utils/repository_request.dart';
import 'package:bluster_mobile/features/registration/domain/entity/registration_entity.dart';
import 'package:bluster_mobile/features/registration/domain/repository/repistration_repository.dart';

class RegistrationRepositoryImpl extends RepositoryRequest
    implements RegistrationRepository {
  final RegistrationApiService api = RegistrationApiService.create();

  @override
  Future<Either<DataError, bool>> register(RegistrationEntity entity) async {
    final response = await request(api.register(entity.toJson()));
    log(response.toString());
    return response.when(left: (left) {
      return Either.left(left);
    }, right: (right) {
      return Either.right(true);
    });
  }
}

final registrationRepositoryImpl = RegistrationRepositoryImpl();
