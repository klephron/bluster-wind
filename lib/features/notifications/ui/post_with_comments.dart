import 'package:bluster_mobile/core/ui/default_comment.dart';
import 'package:bluster_mobile/features/discussion/resources/strings.dart';
import 'package:bluster_mobile/features/notifications/resourscess/strings.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PostWithComments extends StatefulWidget {
  const PostWithComments({super.key});

  @override
  State<PostWithComments> createState() => _PostWithCommentsState();
}

class _PostWithCommentsState extends State<PostWithComments> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 13),
      child: Container(
        width: 335,
        decoration: BoxDecoration(
          border: Border.all(width: Dimen.borderWidth, color: AppColors.stroke),
          borderRadius: BorderRadius.circular(Dimen.radius10),
        ),
        child: const Column(children: [
          NotificationComment(),
          CommentString(
              comment: 'Такой важный опрос',
              date: '1 день',
              nickname: 'Nickname'),
          CommentString(
              comment: 'Такой важный опрос',
              date: '1 день',
              nickname: 'Nickname')
        ]),
      ),
    );
  }
}

class NotificationComment extends StatefulWidget {
  const NotificationComment({super.key});

  @override
  State<NotificationComment> createState() => _NotificationCommentState();
}

class _NotificationCommentState extends State<NotificationComment> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 13),
              child: Container(
                height: 20,
                width: 20,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset('assets/user_pic.jpg'),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                NotificationsStrings.nickname,
                style: getTheme().textTheme.bodyMedium,
              ),
            ),
            Text(NotificationsStrings.date,
                style: getTheme().textTheme.bodySmall),
            Padding(
                padding: const EdgeInsets.only(left: 130),
                child: IconButton(
                  icon: const Icon(
                    Icons.more_horiz,
                  ),
                  onPressed: () {},
                )),
          ],
        ),
        Container(
          width: 304,
          child: Column(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  NotificationsStrings.postMainText,
                  style: getTheme().textTheme.titleMedium,
                ),
              ),
              Text(
                NotificationsStrings.postText,
                style: getTheme().textTheme.bodyMedium,
              ),
            ],
          ),
        ),
        Row(
          children: [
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
            ),
            Padding(
              padding: EdgeInsets.only(left: 10),
              child: IconButton(
                onPressed: () {},
                icon: SvgPicture.asset("assets/comments_icon.svg"),
                iconSize: 20,
              ),
            ),
            Text(DiscussionStrings.raiting,
                style: getTheme().textTheme.bodySmall),
            IconButton(
              onPressed: () {},
              icon: SvgPicture.asset("assets/eye.svg"),
              iconSize: 20,
            ),
            Text(DiscussionStrings.raiting,
                style: getTheme().textTheme.bodySmall)
          ],
        )
      ],
    );
  }
}
