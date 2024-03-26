import 'package:bluster_mobile/core/navigation/NavRoute.dart';
import 'package:bluster_mobile/core/ui/default_button.dart';
import 'package:bluster_mobile/features/settings/presentation/resources/strings.dart';
import 'package:bluster_mobile/features/settings/presentation/view_model/settings_view_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late SettingsViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    viewModel = Provider.of<SettingsViewModel>(context);
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: Text(
          SettingsStrings.settings,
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
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              SettingsStrings.noSettings,
              style: getTheme().textTheme.bodySmall?.copyWith(color: AppColors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: Dimen.paddingVertical13),
            DefaultButton(
              buttonText: SettingsStrings.logout,
              onPressed: () {
                viewModel.logout();
                Navigator.restorablePushNamedAndRemoveUntil(context, NavRoute.auth.name, (route) => false);
              },
            ),
          ],
        ),
      ),
    );
  }
}
