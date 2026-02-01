
class LogoutRequest {
  final String clientId;
  final String refreshToken;

  LogoutRequest({
    required this.clientId,
    required this.refreshToken
  });

  Map<String, dynamic> toJson() => {
    "client_id": clientId,
    "refresh_token": refreshToken
  };
}
