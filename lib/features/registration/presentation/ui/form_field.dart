import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';

class RegistrationFormField extends StatefulWidget {
  final String hint;

  const RegistrationFormField({Key? key, required this.hint}) : super(key: key);

  @override
  State<RegistrationFormField> createState() => _RegistrationFormFieldState();
}

class _RegistrationFormFieldState extends State<RegistrationFormField> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
          top: Dimen.paddingVertical13,
          left: Dimen.paddingHorizontal28,
          right: Dimen.paddingHorizontal28),
      decoration: BoxDecoration(
        border: Border.all(width: Dimen.borderWidth, color: AppColors.stroke),
        borderRadius: BorderRadius.circular(Dimen.radius5),
      ),
      child: Row(
        children: [
          const Padding(
            padding: EdgeInsets.only(left: Dimen.paddingHorizontal12),
          ),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: widget.hint,
                hintStyle: const TextStyle(color: AppColors.textHint),
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
