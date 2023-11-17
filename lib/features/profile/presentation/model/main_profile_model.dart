

class ProfileModel {
  String? username;
  String? email;
  String? phone;
  String? birthDate;
  String? sex;
  String? location;
  int? followers;
  int? followings;
  String? accountType;

  ProfileModel(
      {this.username,
        this.email,
        this.phone,
        this.birthDate,
        this.sex,
        this.location,
        this.followers,
        this.followings,
        this.accountType});
}