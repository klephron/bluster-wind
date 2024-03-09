import 'package:bluster_mobile/network/dto/auth/grant_type.dart';

class RefreshTokenRequest {
  final GrantType grantType;
  final String clientId;
  final String refreshToken;

  RefreshTokenRequest({
    required this.grantType,
    required this.clientId,
    required this.refreshToken
  });

  Map<String, dynamic> toJson() => {
    "grant_type": grantType.name,
    "client_id": clientId,
    "refresh_token": refreshToken
  };
}
