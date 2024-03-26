
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';

abstract class SettingsInteractor{
  Future<Either<DataError, bool>> logout();
}