import 'package:bluster_mobile/core/ui/default_button.dart';
import 'package:bluster_mobile/core/ui/gender_enum.dart';
import 'package:bluster_mobile/core/utils/valid_fields_checker.dart';
import 'package:bluster_mobile/features/registration/presentation/resources/strings.dart';
import 'package:bluster_mobile/core/ui/form_field.dart';
import 'package:bluster_mobile/core/ui/gender_choice.dart';
import 'package:bluster_mobile/features/registration/presentation/ui/registration_view_model.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:provider/provider.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({Key? key}) : super(key: key);

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final textThemes = getTheme().textTheme;
  int selectedOption = 0;

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<RegistrationViewModel>(context);

    return Scaffold(
      backgroundColor: AppColors.white,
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
                  DataFormField(
                    hint: RegistrationStrings.phoneNumber,
                    inputType: TextInputType.phone,
                    onChanged: (value) {
                      setState(() {
                        viewModel.phone = value;
                        viewModel.isPhoneValid =
                            ValidFieldsChecker.isValidPhone(value);
                        viewModel.checkFields();
                      });
                    },
                  ),
                  if (!viewModel.isPhoneValid && viewModel.phone.isNotEmpty)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        padding: const EdgeInsets.only(
                            top: Dimen.paddingVertical5,
                            left: Dimen.paddingHorizontal28),
                        child: Text(
                          RegistrationStrings.invalidPhone,
                          style: getTheme()
                              .textTheme
                              .bodyMedium
                              ?.copyWith(color: AppColors.red),
                        ),
                      ),
                    ),
                  DataFormField(
                    hint: RegistrationStrings.nickname,
                    onChanged: (value) {
                      setState(() {
                        viewModel.checkUsername(value);
                        viewModel.username = value;
                        viewModel.checkFields();
                      });
                    },
                  ),
                  DataFormField(
                    hint: RegistrationStrings.firstname,
                    onChanged: (value) {
                      setState(() {
                        viewModel.firstname = value;
                        viewModel.checkFields();
                      });
                    },
                  ),
                  DataFormField(
                    hint: RegistrationStrings.lastname,
                    onChanged: (value) {
                      setState(() {
                        viewModel.lastname = value;
                        viewModel.checkFields();
                      });
                    },
                  ),
                  DataFormField(
                    hint: RegistrationStrings.birthDate,
                    inputType: const TextInputType.numberWithOptions(decimal: true),
                    onChanged: (value) {
                      setState(() {
                        viewModel.isBirthdayValid =
                            ValidFieldsChecker.isValidDateFormat(value);
                        viewModel.birthDate = value;
                        viewModel.checkFields();
                      });
                    },
                  ),
                  if (!viewModel.isBirthdayValid && viewModel.birthDate.isNotEmpty)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        padding: const EdgeInsets.only(
                            top: Dimen.paddingVertical5,
                            left: Dimen.paddingHorizontal28),
                        child: Text(
                          RegistrationStrings.invalidBirthDate,
                          style: getTheme()
                              .textTheme
                              .bodyMedium
                              ?.copyWith(color: AppColors.red),
                        ),
                      ),
                    ),
                  DataFormField(
                    hint: RegistrationStrings.city,
                    onChanged: (value) {
                      setState(() {
                        viewModel.location = value;
                        viewModel.checkFields();
                      });
                    },
                  ),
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
            GenderChoice(
              onGenderSelectedCallback: (GenderEnum gender) {
                viewModel.gender = gender.name;
                viewModel.checkFields();
              },
            ),
            DataFormField(
              hint: RegistrationStrings.password,
              inputType: TextInputType.visiblePassword,
              onChanged: (value) {
                setState(() {
                  viewModel.checkPassword(value);
                  viewModel.password = value;
                  viewModel.checkFields();
                });
              },
            ),
            DataFormField(
              hint: RegistrationStrings.confirmPassword,
              inputType: TextInputType.visiblePassword,
              onChanged: (value) {
                setState(() {
                  viewModel.confirmPassword = value;
                  viewModel.checkFields();
                });
              },
            ),
            Container(
              padding: const EdgeInsets.only(
                  top: Dimen.paddingVertical5,
                  left: Dimen.paddingHorizontal28,
                  bottom: Dimen.paddingVertical32),
              child: Text(
                viewModel.errorMessage,
                style: textThemes.bodyMedium?.copyWith(color: AppColors.red),
              ),
            ),
            Center(
              child: DefaultButton(
                buttonText: RegistrationStrings.end,
                onPressed: viewModel.isButtonEnabled
                    ? () async {
                        setState(() {
                          viewModel.checkConfirmPassword();
                        });
                        if (viewModel.isPasswordConfirmed) {
                          viewModel.errorMessage = "";
                          await viewModel.register();
                          if (context.mounted && viewModel.isUserRegister) {
                            Navigator.pop(context);
                          }
                        }
                      }
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
