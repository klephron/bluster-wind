
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';

abstract class TokenRepository{
  Future<Either<DataError, bool>> refreshToken ();

  Future<Either<DataError, bool>> logout ();
}