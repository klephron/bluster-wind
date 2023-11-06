
import 'package:bluster_mobile/app/chopper_client.dart';
import 'package:bluster_mobile/features/create_post/domain/entity/create_post_entity.dart';
import 'package:chopper/chopper.dart';

part 'api_service.chopper.dart';

@ChopperApi(baseUrl: "TODO")
abstract class ApiService extends ChopperService{

  @Post(path: "/api/v1/discussion/create")
  Future<Response> createPost(
      @Body() CreatePostEntity entity,
  );

  static ApiService create() {
    return _$ApiService(chopperClient);
  }
}