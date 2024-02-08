import 'package:bluster_mobile/network/dto/auth/grant_type.dart';

class LoginRequest {
  final GrantType grantType;
  final String clientId;
  final String username;
  final String password;

  LoginRequest({
    required this.grantType,
    required this.clientId,
    required this.username,
    required this.password
  });

  Map<String, dynamic> toJson() => {
    "grant_type": grantType.name,
    "client_id": clientId,
    "username": username,
    "password": password
  };
}
