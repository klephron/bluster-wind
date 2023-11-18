
import 'package:bluster_mobile/core/network/dto/profile/profile_response.dart';
import 'package:bluster_mobile/core/network/errors/data_error.dart';
import 'package:bluster_mobile/core/network/utils/either.dart';

abstract class ProfileInteractor{
  Future<Either<DataError, ProfileResponse>> getProfile();

  Future<Either<DataError, ProfileResponse>> getProfileById(int userId);
}