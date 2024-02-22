import 'package:bluster_mobile/core/ui/account_privacy_enum.dart';
import 'package:bluster_mobile/core/ui/gender_enum.dart';
import 'package:bluster_mobile/features/profile/presentation/model/profile_model.dart';

class EditProfileEntity {
  String? firstname;
  String? lastname;
  String? aboutMe;
  String? email;
  DateTime? birthDate;
  GenderEnum? sex;
  String? location;
  AccountPrivacyEnum? accountPrivacy;

  EditProfileEntity(
      {this.firstname,
      this.lastname,
      this.aboutMe,
      this.email,
      this.birthDate,
      this.sex,
      this.location,
      this.accountPrivacy});

  void updateProfileEntity(ProfileModel profileModel) {
    firstname = profileModel.firstname ?? "";
    lastname = profileModel.lastname ?? "";
    aboutMe = profileModel.aboutMe ?? "";
    email = profileModel.email ?? "";
    birthDate = profileModel.birthDate;
    sex = profileModel.sex;
    location = profileModel.location;
    accountPrivacy = profileModel.accountType == AccountPrivacyEnum.PUBLIC
        ? AccountPrivacyEnum.PUBLIC
        : AccountPrivacyEnum.PRIVATE;
  }
}
