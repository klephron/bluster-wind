
import 'package:bluster_mobile/app/chopper_client.dart';
import 'package:bluster_mobile/core/network/dto/create_post/create_post_request.dart';
import 'package:chopper/chopper.dart';

part 'create_post_api_service.chopper.dart';

@ChopperApi(baseUrl: "/api/v1/discussion/create")
abstract class CreatePostApiService extends ChopperService{

  @Post()
  Future<Response> createPost(
      @Body() CreatePostRequest body,
  );

  static CreatePostApiService create() {
    return _$CreatePostApiService(chopperClient);
  }
}