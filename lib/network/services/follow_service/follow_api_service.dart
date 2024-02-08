
import 'package:bluster_mobile/app/chopper_client.dart';
import 'package:chopper/chopper.dart';

part 'follow_api_service.chopper.dart';

@ChopperApi(baseUrl: "/api/v1/user")
abstract class FollowApiService extends ChopperService{
  @Post(path: "/follow/{followId}", optionalBody: true)
  Future<Response> followUser(
      @Path("followId") int followId
      );

  @Post(path: "/unfollow/{followId}", optionalBody: true)
  Future<Response> unfollowUser(
      @Path("followId") int unfollowId
      );
  static FollowApiService create() {
    return _$FollowApiService(chopperClient);
  }
}