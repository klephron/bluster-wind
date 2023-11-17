class AuthEntity {
  final String username;
  final String password;

  AuthEntity({
    required this.username,
    required this.password,
  });

  factory AuthEntity.fromJson(Map<String, dynamic> json) => AuthEntity(
    username: json['username'],
    password: json['password'],
  );

  Map<String, dynamic> toJson() => {
    "username": username,
    "password": password,
  };
}
