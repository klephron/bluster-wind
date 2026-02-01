import 'package:bluster_mobile/core/navigation/NavRoute.dart';
import 'package:bluster_mobile/core/ui/default_button.dart';
import 'package:bluster_mobile/features/authorization/presentation/view_model/auth_view_model.dart';
import 'package:bluster_mobile/features/feed/presentation/resources/feed_type_enum.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/core/ui/form_field.dart';
import 'package:bluster_mobile/features/authorization/presentation/resources/strings.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AuthorizationScreen extends StatefulWidget {
  const AuthorizationScreen({super.key});

  @override
  State<AuthorizationScreen> createState() => _AuthorizationScreenState();
}

class _AuthorizationScreenState extends State<AuthorizationScreen> {
  @override
  Widget build(BuildContext context) {
    final textThemes = getTheme().textTheme;
    final viewModel = Provider.of<AuthorizationViewModel>(context);

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        child: Padding(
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
                    alignment: Alignment.centerLeft,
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
                              if (context.mounted && viewModel.isAuth) {
                                Navigator.pushReplacementNamed(
                                    context, NavRoute.feed.name,
                                    arguments: {"feedType": FeedTypeEnum.HOME});
                              }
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
                  Padding(
                    padding:
                        const EdgeInsets.only(top: Dimen.paddingHorizontal97),
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Padding(
                        padding: const EdgeInsets.only(
                            bottom: Dimen.paddingVertical60),
                        child: DefaultButton(
                          onPressed: () {
                            Navigator.pushNamed(
                                context, NavRoute.registration.name);
                          },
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
      ),
    );
  }
}
