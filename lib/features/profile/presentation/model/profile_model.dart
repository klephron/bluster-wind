import 'package:bluster_mobile/core/network/dto/profile/profile_response.dart';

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
  bool? followsYou;
  bool? isFollowed;

  ProfileModel(
      {this.username = "",
        this.email = "",
        this.phone = "",
        this.birthDate = "",
        this.sex = "",
        this.location = "",
        this.followers = 0,
        this.followings = 0,
        this.accountType = "",
        this.followsYou = false,
        this.isFollowed = false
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