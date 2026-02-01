class ProfileResponse {
  int? id;
  String? username;
  String? firstname;
  String? lastname;
  String? aboutMe;
  String? email;
  String? phone;
  double? birthDate;
  String? sex;
  String? location;
  int? followers;
  int? followings;
  String? accountType;
  bool? followsYou;
  bool? isFollowed;

  ProfileResponse(
      {this.id,
      this.username,
      this.firstname,
      this.lastname,
      this.aboutMe,
      this.email,
      this.phone,
      this.birthDate,
      this.sex,
      this.location,
      this.followers,
      this.followings,
      this.accountType,
      this.followsYou,
      this.isFollowed});

  ProfileResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    username = json['username'];
    firstname = json['firstname'];
    lastname = json['lastname'];
    aboutMe = json['aboutMe'];
    email = json['email'];
    phone = json['phone'];
    birthDate = json['birthDate'];
    sex = json['sex'];
    location = json['location'];
    followers = json['followers'];
    followings = json['followings'];
    accountType = json['accountType'];
    followsYou = json['followsYou'];
    isFollowed = json['isFollowed'];
  }
}
