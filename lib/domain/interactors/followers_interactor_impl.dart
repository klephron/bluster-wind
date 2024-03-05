
import 'package:bluster_mobile/data/repository/followers_repository_impl.dart';
import 'package:bluster_mobile/features/followers/domain/entity/followers_entity.dart';
import 'package:bluster_mobile/features/followers/domain/interactor/followers_interactor.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/utils/either.dart';

class FollowersInteractorImpl extends FollowersInteractor{
  @override
  Future<Either<DataError, FollowersEntity>> getFollowers(int userId, int page, int size) async{
    return await followersRepositoryImpl.getFollowers(userId, page, size);
  }

  @override
  Future<Either<DataError, FollowersEntity>> getFollowings(int userId, int page, int size) async{
    return await followersRepositoryImpl.getFollowings(userId, page, size);
  }
}
final followersInteractorImpl = FollowersInteractorImpl();