import 'dart:developer';

import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class DataFormField extends StatefulWidget {
  final String hint;
  final ValueChanged<String>? onChanged;
  final TextInputType? inputType;
  const DataFormField(
      {Key? key,
      required this.hint,
      this.onChanged,
      this.inputType,})
      : super(key: key);

  @override
  State<DataFormField> createState() => _DataFormFieldState();
}

class _DataFormFieldState extends State<DataFormField> {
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
              keyboardType: widget.inputType,
              decoration: InputDecoration(
                hintText: widget.hint,
                hintStyle: const TextStyle(color: AppColors.textHint),
                border: InputBorder.none,
              ),
              onChanged: (text) {
                widget.onChanged?.call(text);
              },
            ),
          ),
        ],
      ),
    );
  }
}
