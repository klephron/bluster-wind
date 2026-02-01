import 'package:bluster_mobile/app/chopper_client.dart';
import 'package:chopper/chopper.dart';

part 'search_api_service.chopper.dart';

@ChopperApi(baseUrl: "/api/v1")
abstract class SearchApiService extends ChopperService {
  @Get(path: "/discussion/{tagName}")
  Future<Response> getDiscussionsByTag(
      @Path("tagName") String tagName,
      @Query("size") int size,
      @Query("page") int page,
      );

  // todo: по автору, по нику, general поиск

  static SearchApiService create() {
    return _$SearchApiService(chopperClient);
  }
}