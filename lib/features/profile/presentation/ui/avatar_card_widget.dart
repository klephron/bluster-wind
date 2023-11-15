import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';

class AvatarCardWidget extends StatefulWidget {
  const AvatarCardWidget({super.key});

  @override
  State<AvatarCardWidget> createState() => _AvatarCardWidgetState();
}

class _AvatarCardWidgetState extends State<AvatarCardWidget> {
  bool isButtonSelected = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 120,
          margin: const EdgeInsets.only(left: 60),
          padding: const EdgeInsets.only(left: 60, top: 7, right: 9),
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(Dimen.radius5),
              bottomRight: Radius.circular(Dimen.radius5),
            ),
            border: Border.all(
              width: Dimen.borderWidth,
              color: AppColors.stroke,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(width: 16.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Nickname', style: getTheme().textTheme.titleMedium),
                    const SizedBox(height: 5.0),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Девушка', style: getTheme().textTheme.bodyMedium),
                        const SizedBox(height: 5.0),
                        Text('Москва', style: getTheme().textTheme.bodyMedium),
                        const SizedBox(height: 5.0),
                        Text('18 лет', style: getTheme().textTheme.bodyMedium),
                      ],
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.topRight,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      isButtonSelected = !isButtonSelected;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.all(2),
                    width: 26.0,
                    height: 26.0,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(Dimen.radius5),
                      color: isButtonSelected ? AppColors.red : AppColors.stroke,
                    ),
                    child: Icon(
                      isButtonSelected ? Icons.add : Icons.check,
                      color: isButtonSelected ?  AppColors.white : AppColors.grey,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const CircleAvatar(
          radius: 60.0,
          backgroundImage: AssetImage('assets/poll_style_icon_1.png'),
        ),
      ],
    );
  }
}
