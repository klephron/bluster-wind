import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CheckboxButton extends StatelessWidget {
  final String text;
  final int index;
  final bool isSelected;
  final Function(int) onSelect;

  const CheckboxButton(
      {Key? key,
        required this.text,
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
                text,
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