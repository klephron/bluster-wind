import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/features/create_post/presentation/resources/strings/strings.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';


class PollStyleWidget extends StatefulWidget {
  const PollStyleWidget({super.key});

  @override
  State<PollStyleWidget> createState() => _PollStyleWidgetState();
}

class _PollStyleWidgetState extends State<PollStyleWidget> {
  int selectedElement = -1;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Wrap(
                spacing: 13.0,
                children: [
                  PollStyleElement(
                    index: 0,
                    isSelected: selectedElement == 0,
                    onSelect: selectElement,
                    color: Colors.black,
                    text: Strings.standart,
                    iconPath:
                        "assets/poll_style_icon_1.png",
                  ),
                  PollStyleElement(
                    index: 1,
                    isSelected: selectedElement == 1,
                    onSelect: selectElement,
                    color: AppColors.moodGreen,
                    text: Strings.closerToNature,
                    iconPath:
                        "assets/poll_style_icon_2.png",
                  ),
                  PollStyleElement(
                    index: 2,
                    isSelected: selectedElement == 2,
                    onSelect: selectElement,
                    color: AppColors.moodYellow,
                    text: Strings.sunnyMorning,
                    iconPath:
                        "assets/poll_style_icon_3.png",
                  ),
                ],
              )
            ],
          ),
          const SizedBox(height: Dimen.height13),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Wrap(
                spacing: 13.0,
                children: [
                  PollStyleElement(
                    index: 3,
                    isSelected: selectedElement == 3,
                    onSelect: selectElement,
                    color: AppColors.moodPink,
                    text: Strings.gentleSakura,
                    iconPath:
                        "assets/poll_style_icon_4.png",
                  ),
                  PollStyleElement(
                    index: 4,
                    isSelected: selectedElement == 4,
                    onSelect: selectElement,
                    color: AppColors.moodBlue,
                    text: Strings.cozyWinter,
                    iconPath:
                        "assets/poll_style_icon_5.png",
                  ),
                  PollStyleElement(
                    index: 5,
                    isSelected: selectedElement == 5,
                    onSelect: selectElement,
                    color: AppColors.moodRed,
                    text: Strings.combatReadiness,
                    iconPath:
                        "assets/poll_style_icon_6.png",
                  ),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }

  void selectElement(int index) {
    setState(() {
      if (selectedElement == index) {
        selectedElement = -1;
      } else {
        selectedElement = index;
      }
    });
  }
}

class PollStyleElement extends StatelessWidget {
  final int index;
  final bool isSelected;
  final Function(int) onSelect;
  final Color color;
  final String text;
  final String iconPath;

  const PollStyleElement({
    super.key,
    required this.index,
    required this.isSelected,
    required this.onSelect,
    required this.color,
    required this.text,
    required this.iconPath,
  });

  @override
  Widget build(BuildContext context) {
    Color bgColor = isSelected ? color : Colors.white;
    Color textColor = isSelected ? Colors.white : color;
    Color borderColor = isSelected ? color : textColor;

    return GestureDetector(
      onTap: () => onSelect(index),
      child: Container(
        width: (MediaQuery.of(context).size.width - 52.0) / 3,
        height: (MediaQuery.of(context).size.width - 52.0) / 3,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(Dimen.radius10),
          border: Border.all(
            color: borderColor,
            width: Dimen.borderWidth,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: Dimen.paddingLeftPollStyle, top: 11.0),
                child: Text(
                  text,
                  style: getTheme().textTheme.bodyMedium?.copyWith(
                    color: textColor
                  ),
                ),
              ),
            ),
            Expanded(
                child: Container(
              alignment: Alignment.bottomLeft,
              padding: const EdgeInsets.only(left: Dimen.paddingLeftPollStyle),
              child: Image.asset(
                iconPath,
                color: textColor,
              ),
            )),
          ],
        ),
      ),
    );
  }
}
