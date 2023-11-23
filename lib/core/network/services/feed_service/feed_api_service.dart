
import 'package:bluster_mobile/app/chopper_client.dart';
import 'package:chopper/chopper.dart';

part 'feed_api_service.chopper.dart';

@ChopperApi(baseUrl: "/api/v1")
abstract class FeedApiService extends ChopperService {
  @Get(path: "/feed?page={page}&countOnPage={countOnPage}")
  Future<Response> getHomeFeed(
      @Path("page") int page,
      @Path("countOnPage") int countOnPage,
      );

  @Get(path: "/feed/subscriptions?page={page}&countOnPage={countOnPage}")
  Future<Response> getSubsFeed(
      @Path("page") int page,
      @Path("countOnPage") int countOnPage
      );

  static FeedApiService create() {
    return _$FeedApiService(chopperClient);
  }
}