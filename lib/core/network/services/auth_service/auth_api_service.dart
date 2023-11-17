import 'package:bluster_mobile/app/chopper_client.dart';
import 'package:chopper/chopper.dart';

part 'auth_api_service.chopper.dart';

@ChopperApi(baseUrl: "/api/v1/auth/login")
abstract class AuthApiService extends ChopperService {
  @Post()
  Future<Response> login(
    @Body() Map<String, dynamic> entity,
  );

  static AuthApiService create() {
    return _$AuthApiService(chopperClient);
  }
}
