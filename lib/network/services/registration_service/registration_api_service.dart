import 'package:bluster_mobile/app/chopper_client.dart';
import 'package:chopper/chopper.dart';

part 'registration_api_service.chopper.dart';

@ChopperApi(baseUrl: "/api/v1/auth/register")
abstract class RegistrationApiService extends ChopperService {
  @Post()
  Future<Response> register(
    @Body() Map<String, dynamic> entity,
  );

  static RegistrationApiService create() {
    return _$RegistrationApiService(chopperClient);
  }
}
