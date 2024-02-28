
import 'package:bluster_mobile/app/chopper_client.dart';
import 'package:chopper/chopper.dart';

part 'report_api_service.chopper.dart';

@ChopperApi(baseUrl: "/api/v1/report")
abstract class ReportApiService extends ChopperService{
  @Post(path: "/discussion/{discussionId}", optionalBody: true)
  Future<Response> reportDiscussion(
      @Path("discussionId") int discussionId,
      @Body() Map<String, dynamic> body
      );

  @Post(path: "/comment/{commentId}", optionalBody: true)
  Future<Response> reportComment(
      @Path("commentId") int commentId,
      @Body() Map<String, dynamic> body
      );
  static ReportApiService create() {
    return _$ReportApiService(chopperClient);
  }
}