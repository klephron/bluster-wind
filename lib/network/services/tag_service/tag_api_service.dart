import 'package:chopper/chopper.dart';
import '../../../../app/chopper_client.dart';

part 'tag_api_service.chopper.dart';

@ChopperApi(baseUrl: "/api/v1/tag")
abstract class TagApiService extends ChopperService {

  @Get(path: "/all")
  Future<Response> getAllTags();

  static TagApiService create() {
    return _$TagApiService(chopperClient);
  }
}
