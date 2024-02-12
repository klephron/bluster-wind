
import 'package:bluster_mobile/features/profile/presentation/model/profile_model.dart';

class EditProfileEntity {
  String? firstname;
  String? lastname;
  String? aboutMe;
  String? email;
  DateTime? birthDate;
  String? sex;
  String? location;
  String? accountType;

  EditProfileEntity(
      {this.firstname,
        this.lastname,
        this.aboutMe,
        this.email,
        this.birthDate,
        this.sex,
        this.location,
        this.accountType});

  void updateProfileEntity(ProfileModel profileModel) {
    firstname = profileModel.firstname ?? "";
    lastname = profileModel.lastname ?? "";
    aboutMe = profileModel.aboutMe ?? "";
    email = profileModel.email ?? "";
    birthDate = profileModel.birthDate;
    sex = profileModel.sex ?? "";
    location = profileModel.location;
    accountType = profileModel.accountType;
  }
}