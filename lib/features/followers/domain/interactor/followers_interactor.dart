
import 'package:bluster_mobile/features/followers/domain/entity/followers_entity.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';

abstract class FollowersInteractor{
  Future<Either<DataError, FollowersEntity>> getFollowers(int userId, int page, int size);

  Future<Either<DataError, FollowersEntity>> getFollowings(int userId, int page, int size);
}