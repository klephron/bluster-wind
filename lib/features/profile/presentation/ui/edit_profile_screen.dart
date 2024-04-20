import 'package:bluster_mobile/core/navigation/NavRoute.dart';
import 'package:bluster_mobile/core/navigation/arguments/edit_profile_args.dart';
import 'package:bluster_mobile/core/navigation/arguments/profile_args.dart';
import 'package:bluster_mobile/core/ui/account_privacy_enum.dart';
import 'package:bluster_mobile/core/ui/form_field.dart';
import 'package:bluster_mobile/core/ui/gender_enum.dart';
import 'package:bluster_mobile/core/utils/date_converter.dart';
import 'package:bluster_mobile/core/utils/valid_fields_checker.dart';
import 'package:bluster_mobile/features/profile/domain/entity/edit_profile_entity.dart';
import 'package:bluster_mobile/features/profile/presentation/resources/account_type.dart';
import 'package:bluster_mobile/features/profile/presentation/resources/strings.dart';
import 'package:bluster_mobile/features/profile/presentation/ui/privacy_choice_widget.dart';
import 'package:bluster_mobile/core/ui/gender_choice.dart';
import 'package:bluster_mobile/features/profile/presentation/view_model/profile_view_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class EditProfileScreen extends StatefulWidget {
  final EditProfileArgs arguments;

  const EditProfileScreen({super.key, required this.arguments});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  String? firstname;
  String? lastname;
  String? aboutMe;
  String? email;
  String? birthDate;
  GenderEnum? sex;
  String? location;
  AccountPrivacyEnum? accountPrivacy;

  bool isValidEmail = true;
  bool isValidDate = true;

  @override
  void initState() {
    firstname = widget.arguments.firstname;
    lastname = widget.arguments.lastname;
    aboutMe = widget.arguments.aboutMe;
    email = widget.arguments.email;
    birthDate = DateConverter.datetimeToString(widget.arguments.birthDate);
    sex = widget.arguments.sex;
    location = widget.arguments.location;
    accountPrivacy = widget.arguments.accountPrivacy;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<ProfileViewModel>(context);

    return Scaffold(
      backgroundColor: AppColors.white,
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
            Navigator.pushReplacementNamed(context, NavRoute.profile.name,
                arguments:
                    ProfileArgs(accountType: AccountType.mine, userId: null));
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
              onPressed: () async {
                if (isValidDate && isValidEmail) {
                  await viewModel.editProfile(EditProfileEntity(
                      firstname: firstname,
                      lastname: lastname,
                      aboutMe: aboutMe,
                      email: email,
                      birthDate: DateConverter.dateStringToDatetime(birthDate),
                      sex: sex,
                      location: location,
                      accountPrivacy: accountPrivacy));
                  if (context.mounted && viewModel.isSuccessEditProfile) {
                    Navigator.pushReplacementNamed(
                        context, NavRoute.profile.name,
                        arguments: ProfileArgs(
                            accountType: AccountType.mine, userId: null));
                  }
                }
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
              text: firstname,
              onChanged: (value) {
                firstname = value;
              },
            ),
            DataFormField(
              hint: ProfileStrings.lastname,
              text: lastname,
              onChanged: (value) {
                lastname = value;
              },
            ),
            DataFormField(
              hint: ProfileStrings.aboutMe,
              text: aboutMe,
              onChanged: (value) {
                aboutMe = value;
              },
              isMultiline: true
            ),
            DataFormField(
                hint: ProfileStrings.email,
                text: email,
                inputType: TextInputType.emailAddress,
                onChanged: (value) {
                  email = value;
                  setState(() {
                    if (value.isNotEmpty) {
                      isValidEmail = ValidFieldsChecker.isValidEmail(value);
                    } else {
                      isValidEmail = true;
                    }
                  });
                }),
            if (!isValidEmail)
              Container(
                padding: const EdgeInsets.only(
                    top: Dimen.paddingVertical5,
                    left: Dimen.paddingHorizontal28),
                child: Text(
                  ProfileStrings.emailError,
                  style: getTheme()
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: AppColors.red),
                ),
              ),
            DataFormField(
              hint: ProfileStrings.birthDate,
              text: birthDate?.toString() ?? "",
              inputType: const TextInputType.numberWithOptions(decimal: true),
              onChanged: (value) {
                birthDate = value;
                setState(() {
                  isValidDate = ValidFieldsChecker.isValidDateFormat(value);
                });
              },
            ),
            if (!isValidDate)
              Container(
                padding: const EdgeInsets.only(
                    top: Dimen.paddingVertical5,
                    left: Dimen.paddingHorizontal28),
                child: Text(
                  ProfileStrings.dateError,
                  style: getTheme()
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: AppColors.red),
                ),
              ),
            DataFormField(
              hint: ProfileStrings.location,
              text: location,
              onChanged: (value) {
                location = value;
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
            PrivacyChoiceWidget(
              onPrivacySelectedCallback: (AccountPrivacyEnum privacy) {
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
