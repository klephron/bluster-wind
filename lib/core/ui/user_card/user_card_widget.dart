import 'package:bluster_mobile/core/ui/gender_enum.dart';
import 'package:bluster_mobile/core/ui/user_card/user_card_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:flutter/material.dart';

class UserCardWidget extends StatefulWidget {
  final UserCardModel data;
  const UserCardWidget({super.key, required this.data});

  @override
  State<UserCardWidget> createState() => _UserCardWidgetState();
}

class _UserCardWidgetState extends State<UserCardWidget> {

  String? getAgeLocationString(String? age, String? location, GenderEnum? gender) {
    String result = '';
    if (age != null) {
      result += age;
    }
    if (result.isNotEmpty && location != null) {
      result += ', ';
    }
    if (location != null) {
      result += location;
    }
    if ((age != null || location != null) && gender != null) {
      result += ', ';
    }
    if (gender != null) {
      result += gender.transcription;
    }
    return result.isNotEmpty ? result : null;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.account_circle, size: 39),
        const SizedBox(width: 5),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.data.username ?? "Unknown",
                style: getTheme()
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: AppColors.black)),
            Text(getAgeLocationString(widget.data.age, widget.data.location, widget.data.gender) ?? "", style: getTheme().textTheme.bodySmall),
          ],
        ),
        const Spacer(),
        InkWell(
          customBorder: const CircleBorder(),
          onTap: () {
            // Todo всплывашка внизу экрана с параметрами (как в post_card_widget)
          },
          child: const Icon(Icons.more_horiz),
        ),
      ],
    );
  }
}
