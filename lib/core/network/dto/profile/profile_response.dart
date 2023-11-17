
class ProfileResponse {
  String? username;
  String? email;
  String? phone;
  String? birthDate;
  String? sex;
  String? location;
  int? followers;
  int? followings;
  String? accountType;

  ProfileResponse(
      {this.username,
      this.email,
      this.phone,
      this.birthDate,
      this.sex,
      this.location,
      this.followers,
      this.followings,
      this.accountType});

  ProfileResponse.fromJson(Map<String, dynamic> json) {
    username = json['username'];
    email = json['email'];
    phone = json['phone'];
    birthDate = json['birthDate'];
    sex = json['sex'];
    location = json['location'];
    followers = json['followers'];
    followings = json['followings'];
    accountType = json['accountType'];
  }
}
