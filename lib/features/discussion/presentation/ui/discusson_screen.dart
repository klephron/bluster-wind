import 'package:bluster_mobile/features/discussion/presentation/resources/strings.dart';
import 'package:bluster_mobile/features/discussion/presentation/ui/created_poll.dart';
import 'package:bluster_mobile/features/discussion/presentation/ui/tags.dart';
import 'package:bluster_mobile/features/discussion/presentation/ui/user_comment.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DiscussionScreen extends StatefulWidget {
  const DiscussionScreen({super.key});

  @override
  State<DiscussionScreen> createState() => _DiscussionScreenState();
}

class _DiscussionScreenState extends State<DiscussionScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(
            DiscussionStrings.survey,
            style: getTheme().textTheme.bodyMedium,
          ),
          titleSpacing: 0,
          elevation: 0,
          backgroundColor: Colors.transparent,
          leading: IconButton(
            icon: SvgPicture.asset("assets/close_icon.svg"),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: Dimen.paddingHorizontal13),
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      "DiscussionStrings.header",
                      style: getTheme().textTheme.bodyMedium?.copyWith(
                            color: AppColors.black,
                          ),
                    ),
                    Text(
                      "DiscussionStrings.main_text_survey",
                      style: getTheme().textTheme.bodyMedium?.copyWith(
                          color: AppColors.blackMainText
                      ),
                    ),
                    PollWidget(
                      options: [
                        PollOption(text: "DiscussionStrings.option1"),
                        PollOption(text: "DiscussionStrings.option2"),
                      ],
                    ),
                    SizedBox(
                      width: Dimen.width303,
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                top: Dimen.paddingVertical28),
                            child: Align(
                              alignment: Alignment.bottomLeft,
                              child: Text(
                                DiscussionStrings.notes,
                                style: getTheme().textTheme.titleMedium,
                              ),
                            ),
                          ),
                          Text(
                            DiscussionStrings.long_notes,
                            style: getTheme().textTheme.bodyMedium,
                          )
                        ],
                      ),
                    ),
                    UserComment(
                      comment: DiscussionStrings.comment_string,
                      user_nickname: DiscussionStrings.nickname,
                      date: DiscussionStrings.date,
                    ),
                    const Padding(
                      padding: EdgeInsets.only(top: Dimen.paddingVertical22),
                      child: PostTegs(),
                    ),
                  ])),
        ));
  }
}
