import 'package:bluster_mobile/app/chopper_client.dart';
import 'package:chopper/chopper.dart';

part 'followers_api_service.chopper.dart';

@ChopperApi(baseUrl: "/api/v1/user")
abstract class FollowersApiService extends ChopperService {

  @Get(path: "{userId}/followers")
  Future<Response> getFollowers(@Path("userId") int userId,
      @Query("page") int page, @Query("size") int size);

  @Get(path: "{userId}/followings")
  Future<Response> getFollowings(@Path("userId") int userId,
      @Query("page") int page, @Query("size") int size);

  static FollowersApiService create() {
    return _$FollowersApiService(chopperClient);
  }
}
