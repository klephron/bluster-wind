
import 'package:bluster_mobile/app/chopper_client.dart';
import 'package:chopper/chopper.dart';

part 'feed_api_service.chopper.dart';

@ChopperApi(baseUrl: "/api/v1/feed")
abstract class FeedApiService extends ChopperService {
  @Get()
  Future<Response> getHomeFeed(
      @Query("page") int page,
      @Query("countOnPage") int countOnPage,
      );

  @Get(path: "/subscriptions")
  Future<Response> getSubsFeed(
      @Query("page") int page,
      @Query("countOnPage") int countOnPage
      );

  static FeedApiService create() {
    return _$FeedApiService(chopperClient);
  }
}