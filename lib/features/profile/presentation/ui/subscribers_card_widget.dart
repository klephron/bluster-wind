import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SubscribersCardWidget extends StatefulWidget {
  const SubscribersCardWidget({super.key});

  @override
  State<SubscribersCardWidget> createState() => _SubscribersCardWidgetState();
}

class _SubscribersCardWidgetState extends State<SubscribersCardWidget> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: SvgPicture.asset("assets/girl_icon.svg"),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Поддерживает', style: getTheme().textTheme.bodySmall),
                const SizedBox(width: 8.0),
                Text('10000', style: getTheme().textTheme.bodyMedium),
              ],
            ),
          ],
        ),
        Container(
          margin: const EdgeInsets.only(top: 14),
          height: 27.0,
          width: Dimen.borderWidth,
          color: AppColors.stroke,
        ),
        Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 8, top: 8),
              child: SvgPicture.asset("assets/hands_icon.svg"),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Поддерживает', style: getTheme().textTheme.bodySmall),
                const SizedBox(width: 8.0),
                Text('10000', style: getTheme().textTheme.bodyMedium),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
