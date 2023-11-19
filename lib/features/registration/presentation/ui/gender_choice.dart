import 'dart:developer';

import 'package:bluster_mobile/features/registration/presentation/ui/registration_view_model.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class GenderChoice extends StatefulWidget {
  final RegistrationViewModel viewModel;
  const GenderChoice({Key? key, required this.viewModel}) : super(key: key);

  @override
  State<GenderChoice> createState() => _GenderChoiceState();
}

class _GenderChoiceState extends State<GenderChoice> {
  int selectedElement = -1;

  void selectElement(int index) {
    setState(() {
      selectedElement = index;
      widget.viewModel.gender = index == 0 ? "female" : "male";
      widget.viewModel.checkFields();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
          top: Dimen.paddingVertical5, left: Dimen.paddingHorizontal28),
      child: Row(
        children: [
          GenderElement(
              gender: "Женский",
              index: 0,
              isSelected: selectedElement == 0,
              onSelect: selectElement),
          const Padding(
              padding: EdgeInsets.only(right: Dimen.paddingHorizontal28)),
          GenderElement(
              gender: "Мужской",
              index: 1,
              isSelected: selectedElement == 1,
              onSelect: selectElement)
        ],
      ),
    );
  }
}

class GenderElement extends StatelessWidget {
  final String gender;
  final int index;
  final bool isSelected;
  final Function(int) onSelect;

  const GenderElement(
      {Key? key,
      required this.gender,
      required this.index,
      required this.isSelected,
      required this.onSelect})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final btColor = isSelected ? AppColors.red : AppColors.grey;
    return GestureDetector(
      onTap: () => onSelect(index),
      child: Container(
        width: Dimen.width129,
        height: Dimen.height33,
        decoration: BoxDecoration(
          border: Border.all(width: Dimen.borderWidth, color: AppColors.stroke),
          borderRadius: BorderRadius.circular(Dimen.radius5),
        ),
        child: Row(
          children: [
            const Padding(
                padding: EdgeInsets.only(left: Dimen.paddingVertical8)),
            SvgPicture.asset(
              'assets/circle_gray.svg',
              colorFilter: ColorFilter.mode(btColor, BlendMode.srcIn),
            ),
            const Padding(
              padding: EdgeInsets.only(left: Dimen.paddingHorizontal8),
            ),
            Expanded(
              child: Text(
                gender,
                style: getTheme()
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: AppColors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
