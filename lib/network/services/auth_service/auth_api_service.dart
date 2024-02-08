import 'package:bluster_mobile/app/chopper_client.dart';
import 'package:chopper/chopper.dart';

part 'auth_api_service.chopper.dart';

@ChopperApi(baseUrl: "/realms/bluster_realm/protocol/openid-connect")
abstract class AuthApiService extends ChopperService {
  @Post(path: "/token")
  Future<Response> login(
    @Body() Map<String, dynamic> request,
  );

  @Post(path: "/token")
  Future<Response> refreshToken(
    @Body() Map<String, dynamic> request,
  );

  @Post(path: "/logout")
  Future<Response> logout(
    @Body() Map<String, dynamic> request,
  );

  static AuthApiService create() {
    return _$AuthApiService(chopperClient);
  }
}
