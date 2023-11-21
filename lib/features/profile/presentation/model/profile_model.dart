import 'package:bluster_mobile/core/network/dto/profile/profile_response.dart';

class ProfileModel {
  String? username = "";
  String? email = "";
  String? phone = "";
  String? birthDate = "";
  String? sex = "";
  String? location = "";
  int? followers = 0;
  int? followings = 0;
  String? accountType = "";
  bool followsYou = false;
  bool isFollowed = false;

  ProfileModel(
      {this.username,
        this.email,
        this.phone,
        this.birthDate,
        this.sex,
        this.location,
        this.followers,
        this.followings,
        this.accountType,
        required this.followsYou,
        required this.isFollowed
      });

  void updateProfile(ProfileResponse response) {
    username = response.username ?? username;
    email = response.email ?? email;
    phone = response.phone ?? phone;
    birthDate = response.birthDate ?? birthDate;
    sex = response.sex ?? sex;
    location = response.location ?? location;
    followers = response.followers ?? followers;
    followings = response.followings ?? followings;
    accountType = response.accountType ?? accountType;
    followsYou = response.followsYou ?? followsYou;
    isFollowed = response.isFollowed ?? isFollowed;
  }
}