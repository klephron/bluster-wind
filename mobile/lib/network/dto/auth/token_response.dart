class TokenResponse {
  String? accessToken;
  int? expiresIn;
  int? refreshExpiresIn;
  String? refreshToken;
  String? tokenType;
  int? notBeforePolicy;
  String? sessionState;
  String? scope;

  TokenResponse(
      {this.accessToken,
      this.expiresIn,
      this.refreshExpiresIn,
      this.refreshToken,
      this.tokenType,
      this.notBeforePolicy,
      this.sessionState,
      this.scope});

  TokenResponse.fromJson(Map<String, dynamic> json) {
    accessToken = json["access_token"];
    expiresIn = json["expires_in"];
    refreshExpiresIn = json["refresh_expires_in"];
    refreshToken = json["refresh_token"];
    tokenType = json["token_type"];
    notBeforePolicy = json["not-before-policy"];
    sessionState = json["session_state"];
    scope = json["scope"];
  }
}
