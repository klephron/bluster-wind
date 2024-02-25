
class LogoutRequest {
  final String clientId;
  final String refreshToken;

  LogoutRequest({
    required this.clientId,
    required this.refreshToken
  });

  Map<String, dynamic> toJson() => {
    "clientId": clientId,
    "refreshToken": refreshToken
  };
}
