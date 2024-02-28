
import 'package:bluster_mobile/app/chopper_client.dart';
import 'package:chopper/chopper.dart';

part 'discussion_api_service.chopper.dart';

@ChopperApi(baseUrl: "/api/v1/discussion")
abstract class DiscussionApiService extends ChopperService {

  @Get(path: "/post/{discussionId}")
  Future<Response> getDiscussionById(
      @Path("discussionId") int discussionId,
      );

  static DiscussionApiService create() {
    return _$DiscussionApiService(chopperClient);
  }
}