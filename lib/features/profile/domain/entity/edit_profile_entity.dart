import 'package:bluster_mobile/core/ui/account_privacy_enum.dart';
import 'package:bluster_mobile/core/ui/gender_enum.dart';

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
}
