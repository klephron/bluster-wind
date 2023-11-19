import 'dart:developer';

import 'package:bluster_mobile/core/ui/default_button.dart';
import 'package:bluster_mobile/features/authorization/presentation/view_model/auth_view_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/core/ui/form_field.dart';
import 'package:bluster_mobile/features/authorization/presentation/resources/strings.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AuthorizationPage extends StatefulWidget {
  const AuthorizationPage({super.key});

  @override
  State<AuthorizationPage> createState() => _AuthorizationPageState();
}

class _AuthorizationPageState extends State<AuthorizationPage> {
  @override
  Widget build(BuildContext context) {
    final textThemes = getTheme().textTheme;
    final viewModel = Provider.of<AuthorizationViewModel>(context);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: Dimen.paddingVertical90),
        child: SafeArea(
          child: Center(
            child: Column(
              children: [
                Text(
                  AuthStrings.logInAcc,
                  style: textThemes.titleMedium,
                ),
                SizedBox(
                  width: Dimen.width135,
                  child: Text(
                    AuthStrings.fillData,
                    style: textThemes.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(top: Dimen.paddingVertical35),
                ),
                DataFormField(
                  hint: AuthStrings.nick,
                  onChanged: (value) {
                    setState(() {
                      viewModel.loginString = value;
                      viewModel.checkFields();
                    });
                  },
                ),
                const Padding(
                  padding: EdgeInsets.only(top: Dimen.paddingVertical13),
                ),
                DataFormField(
                  hint: AuthStrings.password,
                  onChanged: (value) {
                    setState(() {
                      viewModel.passwordString = value;
                      viewModel.checkFields();
                    });
                  },
                ),
                Container(
                  alignment: Alignment.centerLeft ,
                  padding: const EdgeInsets.only(
                      top: Dimen.paddingVertical5,
                      left: Dimen.paddingHorizontal28,
                  ),
                  child: Text(
                    viewModel.errorMessage,
                    style:
                        textThemes.bodyMedium?.copyWith(color: AppColors.red),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(top: Dimen.paddingVertical17),
                ),
                DefaultButton(
                  buttonText: AuthStrings.logIn,
                  onPressed: viewModel.isButtonEnabled
                      ? () async {
                          {
                            setState(() {
                              viewModel.errorMessage = "";
                            });
                            await viewModel.login();
                          }
                        }
                      : null,
                ),
                const Padding(
                  padding: EdgeInsets.only(top: Dimen.paddingVertical22),
                ),
                GestureDetector(
                  onTap: null,
                  //TODO: добавить переход на экран восстановления пароля
                  child: Column(
                    children: [
                      Text(
                        AuthStrings.restorePassword,
                        style: textThemes.bodyMedium
                            ?.copyWith(color: AppColors.black),
                      ),
                      Container(
                        padding: const EdgeInsets.only(top: 2),
                        height: 1,
                        width: 169,
                        color: AppColors.red,
                      ),
                    ],
                  ),
                ),
                const Expanded(
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: EdgeInsets.only(bottom: Dimen.paddingVertical60),
                      child: DefaultButton(
                        onPressed: null,
                        buttonText: AuthStrings.register,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
