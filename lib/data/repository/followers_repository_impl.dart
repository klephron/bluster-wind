
import 'package:bluster_mobile/data/mappers/followers_mapper.dart';
import 'package:bluster_mobile/features/followers/domain/entity/followers_entity.dart';
import 'package:bluster_mobile/features/followers/domain/repository/followers_repository.dart';
import 'package:bluster_mobile/network/dto/followers/followers_response.dart';
import 'package:bluster_mobile/network/errors/data_error.dart';
import 'package:bluster_mobile/network/services/followers_service/followers_api_service.dart';
import 'package:bluster_mobile/network/utils/either.dart';
import 'package:bluster_mobile/network/utils/repository_request.dart';

class FollowersRepositoryImpl extends RepositoryRequest implements FollowersRepository{
  final FollowersApiService api = FollowersApiService.create();

  @override
  Future<Either<DataError, FollowersEntity>> getFollowers(int userId, int page, int size) async{
    final response = await request(api.getFollowers(userId, page, size));
    return response.when(left: (left) {
      return Either.left(left);
    }, right: (right) {
      if (right == null) {
        return Either.left(DataError.noData());
      }
      return Either.right(FollowersResponse.fromJson(right).toEntity());
    });
  }

  @override
  Future<Either<DataError, FollowersEntity>> getFollowings(int userId, int page, int size) async{
    final response = await request(api.getFollowings(userId, page, size));
    return response.when(left: (left) {
      return Either.left(left);
    }, right: (right) {
      if (right == null) {
        return Either.left(DataError.noData());
      }
      return Either.right(FollowersResponse.fromJson(right).toEntity());
    });
  }
}

final followersRepositoryImpl = FollowersRepositoryImpl();