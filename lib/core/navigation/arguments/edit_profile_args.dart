import 'package:bluster_mobile/core/ui/account_privacy_enum.dart';
import 'package:bluster_mobile/core/ui/gender_enum.dart';

class EditProfileArgs {
  final String? firstname;
  final String? lastname;
  final String? aboutMe;
  final String? email;
  final DateTime? birthDate;
  final GenderEnum? sex;
  final String? location;
  final AccountPrivacyEnum? accountPrivacy;

  EditProfileArgs({this.firstname, this.lastname, this.aboutMe, this.email,
      this.birthDate, this.sex, this.location, this.accountPrivacy});
}
