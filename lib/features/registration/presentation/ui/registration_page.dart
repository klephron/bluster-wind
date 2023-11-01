import 'package:bluster_mobile/features/create_post/presentation/ui/create_poll_widget.dart';
import 'package:bluster_mobile/features/registration/presentation/resources/strings.dart';
import 'package:bluster_mobile/features/registration/presentation/ui/form_field.dart';
import 'package:bluster_mobile/features/registration/presentation/ui/gender_choice.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:bluster_mobile/core/resources/app_colors.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({Key? key}) : super(key: key);

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final textThemes = getTheme().textTheme;
  int selectedOption = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: Dimen.paddingVertical66),
        child: ListView(
          children: [
            Center(
              child: Column(
                children: [
                  Text(
                    RegistrationStrings.registration,
                    style: textThemes.titleMedium,
                  ),
                  Text(
                    RegistrationStrings.base,
                    style: textThemes.titleLarge,
                  ),
                  Container(
                    padding:
                        const EdgeInsets.only(top: Dimen.paddingVertical12),
                    width: Dimen.width183,
                    child: Text(
                      RegistrationStrings.enjoy,
                      style: textThemes.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const Padding(
                      padding: EdgeInsets.only(top: Dimen.paddingVertical22)),
                  const RegistrationFormField(
                      hint: RegistrationStrings.phoneNumber),
                  const RegistrationFormField(
                      hint: RegistrationStrings.nickname),
                  const RegistrationFormField(
                      hint: RegistrationStrings.birthDate),
                  const RegistrationFormField(hint: RegistrationStrings.city),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.only(
                  top: Dimen.paddingVertical8, left: Dimen.paddingHorizontal28),
              child: Text(
                RegistrationStrings.chooseGender,
                style: textThemes.bodyMedium,
              ),
            ),
            GenderChoice(),
            const RegistrationFormField(hint: RegistrationStrings.password),
            const RegistrationFormField(
                hint: RegistrationStrings.confirmPassword),
            Container(
              padding: const EdgeInsets.only(
                  top: Dimen.paddingVertical5,
                  left: Dimen.paddingHorizontal28,
                  bottom: Dimen.paddingVertical32),
              child: Text(
                RegistrationStrings.wrongPassword,
                style: textThemes.bodyMedium?.copyWith(color: AppColors.red),
              ),
            ),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    minimumSize: const Size(Dimen.width186, Dimen.height35),
                    backgroundColor: AppColors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(Dimen.radius5),
                    )),
                onPressed: () {},
                child: const Text(RegistrationStrings.end),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
