
import 'package:bluster_mobile/app/chopper_client.dart';
import 'package:chopper/chopper.dart';

part 'react_api_service.chopper.dart';

@ChopperApi(baseUrl: "/api/v1/discussion")
abstract class ReactApiService extends ChopperService{

  @Post(path: "/react/{discussionId}", optionalBody: true)
  Future<Response> reactDiscussion(
      @Path("discussionId") int discussionId,
      @Query("reaction") String reaction
      );

  @Post(path: "/comment/react/{commentId}", optionalBody: true)
  Future<Response> reactComment(
      @Path("commentId") int commentId,
      @Query("reaction") String reaction
      );

  static ReactApiService create() {
    return _$ReactApiService(chopperClient);
  }
}