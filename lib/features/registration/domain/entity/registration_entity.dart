class RegistrationEntity {
  final String phone;
  final String username;
  final String firstname;
  final String lastname;
  final String birthDate;
  final String location;
  final String sex;
  final String password;

  RegistrationEntity({
    required this.phone,
    required this.username,
    required this.firstname,
    required this.lastname,
    required this.birthDate,
    required this.location,
    required this.sex,
    required this.password,
  });

  Map<String, dynamic> toJson() => {
    "phone": phone,
    "username": username,
    "firstname": firstname,
    "lastname": lastname,
    "birthDate": birthDate,
    "location": location,
    "sex": sex,
    "password": password,
  };
}
