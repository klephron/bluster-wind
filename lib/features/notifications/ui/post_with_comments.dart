import 'package:bluster_mobile/core/ui/default_comment.dart';
import 'package:bluster_mobile/features/notifications/resourscess/strings.dart';
import 'package:bluster_mobile/features/notifications/ui/notification_comment.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';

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
          NotificationComment(
              comments: [
                CommentString(
                    comment: 'Такой важный опрос',
                    date: '1 день',
                    nickname: 'Nickname'),
                CommentString(
                    comment: 'Такой важный опрос',
                    date: '1 день',
                    nickname: 'Nickname'),
              ],
              postMainText: NotificationsStrings.postMainText,
              date: NotificationsStrings.date,
              nickname: NotificationsStrings.nickname,
              postText: NotificationsStrings.postText)
        ]),
      ),
    );
  }
}
