class RegistrationEntity {
  final String phone;
  final String username;
  final String birthDate;
  final String location;
  final String sex;
  final String password;

  RegistrationEntity({
    required this.phone,
    required this.username,
    required this.birthDate,
    required this.location,
    required this.sex,
    required this.password,
  });

  factory RegistrationEntity.fromJson(Map<String, dynamic> json) =>
      RegistrationEntity(
          phone: json["phone"],
          username: json["username"],
          birthDate: json["birthDate"],
          location: json["location"],
          sex: json["sex"],
          password: json["password"]);

  Map<String, dynamic> toJson() => {
    "phone": phone,
    "username": username,
    "birthDate": birthDate,
    "location": location,
    "sex": sex,
    "password": password,
  };
}
