import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';

class DefaultButton extends StatelessWidget {
  final String buttonText;
  final VoidCallback? onPressed;

  const DefaultButton(
      {Key? key, required this.buttonText, required this.onPressed})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
          minimumSize: const Size(Dimen.width186, Dimen.height35),
          backgroundColor: AppColors.red,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Dimen.radius5),
          )),
      onPressed: onPressed,
      child: Text(
        buttonText,
        style:
            getTheme().textTheme.bodyMedium?.copyWith(color: AppColors.white),
      ),
    );
  }
}
