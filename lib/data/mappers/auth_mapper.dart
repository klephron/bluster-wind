
import 'package:bluster_mobile/features/authorization/domain/entity/auth_entity.dart';
import 'package:bluster_mobile/network/dto/auth/grant_type.dart';
import 'package:bluster_mobile/network/dto/auth/login_request.dart';

extension LoginEntityToRequest on LoginEntity{
  LoginRequest toRequest() {
    return LoginRequest(
      grantType: GrantType.password,
      clientId: clientId,
      username: username,
      password: password
    );
  }
}