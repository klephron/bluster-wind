import 'dart:developer';

import 'package:bluster_mobile/core/ui/default_button.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/core/ui/form_field.dart';
import 'package:bluster_mobile/features/authorization/presentation/resources/strings.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';

class AuthorizationPage extends StatelessWidget {
  const AuthorizationPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final textThemes = getTheme().textTheme;

    return Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(top: Dimen.paddingVertical90),
          child: ListView(
            children: [
              Center(
                child: Column(
                  children: [
                    Text(
                      AuthStrings.logInAcc,
                      style: textThemes.titleLarge,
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
                    const DataFormField(hint: AuthStrings.nick),
                    const Padding(
                      padding: EdgeInsets.only(top: Dimen.paddingVertical13),
                    ),
                    const DataFormField(hint: AuthStrings.password),
                    const Padding(
                      padding: EdgeInsets.only(top: Dimen.paddingVertical28),
                    ),
                    const DefaultButton(
                      buttonText: AuthStrings.logIn,
                      onPressed: null,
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
                  ],
                ),
              ),
            ],
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: const Padding(
          padding: EdgeInsets.only(bottom: Dimen.paddingVertical60),
          child:
              DefaultButton(buttonText: AuthStrings.register, onPressed: null),
        ),
    );
  }
}
