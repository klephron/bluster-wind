import 'dart:developer';

import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/utils/either.dart';
import 'package:bluster_mobile/data/repository/registration_repository_impl.dart';
import 'package:bluster_mobile/features/registration/domain/entity/registration_entity.dart';
import 'package:bluster_mobile/features/registration/domain/interactor/registration_interactor.dart';

class RegistrationInteractorImpl implements RegistrationInteractor {
  @override
  Future<Either<DataError, bool>> register (RegistrationEntity entity) async {
    final response =  await registrationRepositoryImpl.register(entity);
    return response.when(
        left: (left) {
          return Either.left(left);
        },
        right: (right) {
          return Either.right(true);
        });
  }
}

final registrationInteractorImpl = RegistrationInteractorImpl();