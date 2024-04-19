import 'package:bluster_mobile/app/chopper_client.dart';
import 'package:bluster_mobile/network/dto/tag/tag_request.dart';
import 'package:chopper/chopper.dart';

part 'tag_api_service.chopper.dart';

@ChopperApi(baseUrl: "/api/v1/tag")
abstract class TagApiService extends ChopperService {

  @Get(path: "/all")
  Future<Response> getAllTags();

  @Get(path: "/favorite/tags/{userId}")
  Future<Response> getFavoriteTags(
      @Path("userId") int userId,
      );

  @Post(path: "/favorite/a dd", optionalBody: true)
  Future<Response> addFavoriteTags(
      @Body() List<TagRequest> body
      );

  @Delete(path: "/favorite/{title}")
  Future<Response> deleteFavoriteTag(
      @Path("title") String title,
      );

  static TagApiService create() {
    return _$TagApiService(chopperClient);
  }
}
