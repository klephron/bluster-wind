import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:flutter/material.dart';

class CommentString extends StatelessWidget {
  final String comment;
  final String date;
  final String nickname;
  const CommentString(
      {super.key,
      required this.comment,
      required this.date,
      required this.nickname});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 15),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                height: 20,
                width: 20,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset('assets/user_pic.jpg'),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  nickname,
                  style: getTheme().textTheme.bodyMedium,
                ),
              ),
              Text(date, style: getTheme().textTheme.bodySmall),
              Padding(
                  padding: const EdgeInsets.only(left: 120),
                  child: IconButton(
                    icon: const Icon(
                      Icons.more_horiz,
                    ),
                    onPressed: () {},
                  )),
            ],
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(comment,
                style: const TextStyle(
                  fontFamily: 'Evolventa',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                )),
          ),
        ],
      ),
    );
  }
}
