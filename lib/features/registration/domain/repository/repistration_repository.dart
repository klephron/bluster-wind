import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/utils/either.dart';
import 'package:bluster_mobile/features/registration/domain/entity/registration_entity.dart';

abstract class RegistrationRepository {
  Future<Either<DataError, bool>> register ( RegistrationEntity entity );
}