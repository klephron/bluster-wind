
import 'package:bluster_mobile/app/chopper_client.dart';
import 'package:chopper/chopper.dart';

part 'comments_list_api_service.chopper.dart';

@ChopperApi(baseUrl: "/api/v1/discussion")
abstract class CommentsApiService extends ChopperService {
  @Get(path: "/{discussionId}/comments")
  Future<Response> getComments(
      @Path("discussionId") int discussionId,
      @Query("page") int page,
      @Query("countOnPage") int countOnPage,
      );

  @Post(path: "/{discussionId}/comment")
  Future<Response> comment(
      @Body() Map<String, dynamic> body,
      @Path("discussionId") int discussionId
  );

  static CommentsApiService create() {
    return _$CommentsApiService(chopperClient);
  }
}