
class EditProfileRequest {
  String? firstname;
  String? lastname;
  String? aboutMe;
  String? email;
  double? birthDate;
  String? sex;
  String? location;
  String? accountType;

  EditProfileRequest(
      {this.firstname,
        this.lastname,
        this.aboutMe,
        this.email,
        this.birthDate,
        this.sex,
        this.location,
        this.accountType});

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['firstname'] = firstname;
    data['lastname'] = lastname;
    data['aboutMe'] = aboutMe;
    data['email'] = email;
    data['birthDate'] = birthDate;
    data['sex'] = sex;
    data['location'] = location;
    data['accountType'] = accountType;
    return data;
  }
}