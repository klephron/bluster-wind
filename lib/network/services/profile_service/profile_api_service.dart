import 'package:bluster_mobile/app/chopper_client.dart';
import 'package:chopper/chopper.dart';

part 'profile_api_service.chopper.dart';

@ChopperApi(baseUrl: "/api/v1")
abstract class ProfileApiService extends ChopperService {
  @Get(path: "/user/profile")
  Future<Response> getProfile();

  @Get(path: "/user/{userId}")
  Future<Response> getProfileById(@Path("userId") int userId);

  @Get(path: "/discussion/user/{userId}")
  Future<Response> getDiscussions(
    @Path("userId") int userId,
    @Query("page") int page,
    @Query("size") int size,
  );

  @Put(path: "/user/profile/edit")
  Future<Response> editProfile(@Body() Map<String, dynamic> body);

  static ProfileApiService create() {
    return _$ProfileApiService(chopperClient);
  }
}
