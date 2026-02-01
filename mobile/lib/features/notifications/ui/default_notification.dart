import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:flutter/material.dart';

class DefaultNotification extends StatefulWidget {
  final String mainInfo;
  final String time;
  const DefaultNotification(
      {super.key, required this.mainInfo, required this.time});

  @override
  State<DefaultNotification> createState() => _DefaultNotificationState();
}

class _DefaultNotificationState extends State<DefaultNotification> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 13.0),
          child: Container(
            height: 39,
            width: 39,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset('assets/user_pic.jpg'),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 9, top: 13),
          child: Container(
            width: 234,
            height: 56,
            child: Column(
              children: [
                Align(
                    alignment: Alignment.topLeft,
                    child: Text(widget.mainInfo,
                        style: getTheme().textTheme.bodyMedium)),
                Align(
                    alignment: Alignment.topLeft,
                    child: Text(widget.time,
                        style: getTheme().textTheme.bodySmall))
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 60),
          child: IconButton(
            icon: const Icon(
              Icons.more_horiz,
            ),
            onPressed: () {},
          ),
        )
      ],
    );
  }
}
