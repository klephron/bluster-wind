import 'package:bluster_mobile/core/ui/account_privacy_enum.dart';
import 'package:bluster_mobile/core/ui/form_field.dart';
import 'package:bluster_mobile/core/ui/gender_enum.dart';
import 'package:bluster_mobile/features/profile/domain/entity/edit_profile_entity.dart';
import 'package:bluster_mobile/features/profile/presentation/resources/strings.dart';
import 'package:bluster_mobile/features/profile/presentation/ui/privacy_choice.dart';
import 'package:bluster_mobile/core/ui/gender_choice.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class EditProfileScreen extends StatefulWidget {
  final EditProfileEntity profileEntity;

  const EditProfileScreen({super.key, required this.profileEntity});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  @override
  Widget build(BuildContext context) {
    //final viewModel = Provider.of<ProfileViewModel>(context);
    String? firstname = widget.profileEntity.firstname;
    String? lastname = widget.profileEntity.lastname;
    String? aboutMe = widget.profileEntity.aboutMe;
    String? email = widget.profileEntity.email;
    DateTime? birthDate = widget.profileEntity.birthDate;
    GenderEnum? sex = widget.profileEntity.sex;
    String? location = widget.profileEntity.location;
    AccountPrivacy? accountPrivacy = widget.profileEntity.accountPrivacy;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          ProfileStrings.editProfile,
          style: getTheme().textTheme.bodyMedium,
        ),
        titleSpacing: 0,
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: SvgPicture.asset("assets/close_icon.svg"),
          splashRadius: Dimen.splashRadius20,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: AppColors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(Dimen.radius5),
                ),
                foregroundColor: AppColors.grey,
              ),
              onPressed: () {
                //TODO
              },
              child: Text(
                ProfileStrings.save,
                style: getTheme()
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: AppColors.white),
              ),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DataFormField(
              hint: ProfileStrings.firstname,
              text: widget.profileEntity.firstname,
              onChanged: (value) {
                firstname = value;
              },
            ),
            DataFormField(
              hint: ProfileStrings.lastname,
              text: widget.profileEntity.lastname,
              onChanged: (value) {
                lastname = value;
              },
            ),
            DataFormField(
              hint: ProfileStrings.aboutMe,
              text: widget.profileEntity.aboutMe,
              onChanged: (value) {
                aboutMe = value;
              },
            ),
            DataFormField(
              hint: ProfileStrings.email,
              text: widget.profileEntity.email,
              inputType: TextInputType.emailAddress,
              onChanged: (value) {
                email = value;
              },
            ),
            DataFormField(
              hint: ProfileStrings.birthDate,
              text: widget.profileEntity.birthDate.toString(),
              inputType: TextInputType.datetime,
              onChanged: (value) {
                birthDate = DateTime.parse(value);
              },
            ),
            DataFormField(
              hint: ProfileStrings.location,
              text: widget.profileEntity.location,
              onChanged: (value) {
                firstname = value;
              },
            ),
            Padding(
              padding: const EdgeInsets.only(
                  top: Dimen.paddingVertical13,
                  left: Dimen.paddingHorizontal28,
                  right: Dimen.paddingHorizontal28),
              child: Text(
                ProfileStrings.gender,
                style: getTheme().textTheme.bodyMedium?.copyWith(
                      color: AppColors.black,
                    ),
              ),
            ),
            GenderChoice(
              onGenderSelectedCallback: (GenderEnum gender) {
                sex = gender;
              },
              alreadySelectedGender: sex,
            ),
            Padding(
              padding: const EdgeInsets.only(
                  top: Dimen.paddingVertical13,
                  left: Dimen.paddingHorizontal28,
                  right: Dimen.paddingHorizontal28),
              child: Text(
                ProfileStrings.accountPrivacy,
                style: getTheme().textTheme.bodyMedium?.copyWith(
                  color: AppColors.black,
                ),
              ),
            ),
            PrivacyChoice(
                onPrivacySelectedCallback: (AccountPrivacy privacy) {
                  accountPrivacy = privacy;
                },
                alreadySelectedPrivacy: accountPrivacy,
              ),

          ],
        ),
      ),
    );
  }
}
