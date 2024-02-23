import 'package:bluster_mobile/core/ui/account_privacy_enum.dart';
import 'package:bluster_mobile/core/ui/gender_enum.dart';
import 'package:bluster_mobile/core/utils/date_converter.dart';
import 'package:bluster_mobile/network/dto/profile/profile_response.dart';

class ProfileModel {
  int? id;
  String? username;
  String? firstname;
  String? lastname;
  String? aboutMe;
  String? email;
  String? phone;
  DateTime? birthDate;
  GenderEnum? sex;
  String? location;
  int? followers;
  int? followings;
  AccountPrivacyEnum? accountType;
  bool? followsYou;
  bool? isFollowed;

  ProfileModel(
      {this.id = 0,
      this.username = "",
      this.firstname = "",
      this.lastname = "",
      this.aboutMe = "",
      this.email = "",
      this.phone = "",
      this.birthDate,
      this.sex,
      this.location = "",
      this.followers = 0,
      this.followings = 0,
      this.accountType,
      this.followsYou = false,
      this.isFollowed = false});

  void updateProfile(ProfileResponse response) {
    id = response.id ?? id;
    username = response.username ?? username;
    firstname = response.firstname ?? firstname;
    lastname = response.lastname ?? lastname;
    aboutMe = response.aboutMe ?? aboutMe;
    email = response.email ?? email;
    phone = response.phone ?? phone;
    birthDate = DateConverter.timestampToDatetime(response.birthDate);
    sex = response.sex == null
        ? sex
        : response.sex == GenderEnum.MALE.name
            ? GenderEnum.MALE
            : GenderEnum.FEMALE;
    location = response.location ?? location;
    followers = response.followers ?? followers;
    followings = response.followings ?? followings;
    accountType = response.accountType == null
        ? accountType
        : response.accountType == AccountPrivacyEnum.PUBLIC.name
            ? AccountPrivacyEnum.PUBLIC
            : AccountPrivacyEnum.PRIVATE;
    followsYou = response.followsYou ?? followsYou;
    isFollowed = response.isFollowed ?? isFollowed;
  }
}
