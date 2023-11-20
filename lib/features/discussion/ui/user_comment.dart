import 'package:bluster_mobile/features/discussion/resources/strings.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class UserComment extends StatefulWidget {
  String comment;
  String user_nickname;
  String date;

  UserComment({
    super.key,
    required this.comment,
    required this.user_nickname,
    required this.date,
  });

  @override
  State<UserComment> createState() => _UserCommentState();
}

class _UserCommentState extends State<UserComment> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              DiscussionStrings.comments,
              style: getTheme().textTheme.bodyMedium,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                DiscussionStrings.comments_count,
                style: getTheme().textTheme.bodySmall,
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: SvgPicture.asset("assets/arrow_up.svg"),
              iconSize: 20,
            ),
            Text(DiscussionStrings.raiting,
                style: getTheme().textTheme.bodySmall),
            IconButton(
              onPressed: () {},
              icon: SvgPicture.asset("assets/arrow_down.svg"),
              iconSize: 20,
            )
          ],
        ),
        Container(
          decoration: BoxDecoration(
            border:
                Border.all(width: Dimen.borderWidth, color: AppColors.stroke),
            borderRadius: BorderRadius.circular(Dimen.radius10),
          ),
          child: Column(children: [
            CommentString(widget: widget),
            Padding(
              padding: const EdgeInsets.only(bottom: 15),
              child: CommentString(widget: widget),
            )
          ]),
        ),
      ],
    );
  }
}

class CommentString extends StatelessWidget {
  const CommentString({
    super.key,
    required this.widget,
  });

  final UserComment widget;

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
                  widget.user_nickname,
                  style: getTheme().textTheme.bodyMedium,
                ),
              ),
              Text(widget.date, style: getTheme().textTheme.bodySmall),
              Padding(
                  padding: const EdgeInsets.only(left: 160),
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
            child: Text(widget.comment,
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
