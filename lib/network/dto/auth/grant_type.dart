enum GrantType{
  password("password"),
  refreshToken("refresh_token");

  final String name;
  const GrantType(this.name);
}

const String clientId = "bluster-rest-api";