
import 'package:bluster_mobile/app/chopper_client.dart';
import 'package:chopper/chopper.dart';

part 'profile_api_service.chopper.dart';

@ChopperApi(baseUrl: "/api/v1/user")
abstract class ProfileApiService extends ChopperService{

  @Get()
  Future<Response> getProfile();

  @Get(path: "/{userId}")
  Future<Response> getProfileById(
      @Path("userId") int userId
      );

  @Post(path: "/follow/{followId}", optionalBody: true)
  Future<Response> followUser(
      @Path("followId") int followId
      );

  @Post(path: "/unfollow/{followId}", optionalBody: true)
  Future<Response> unfollowUser(
      @Path("followId") int followId
      );

  static ProfileApiService create() {
    return _$ProfileApiService(chopperClient);
  }
}