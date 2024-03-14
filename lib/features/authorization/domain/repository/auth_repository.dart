import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';
import 'package:bluster_mobile/features/authorization/domain/entity/auth_entity.dart';

abstract class AuthRepository {
  Future<Either<DataError, bool>> login ( LoginEntity entity );

  Future<Either<DataError, bool>> refreshToken ();

  Future<Either<DataError, bool>> logout ();
}