import 'package:bluster_mobile/features/create_post/presentation/view_model/create_post_view_model.dart';
import 'package:bluster_mobile/features/discussion/ui/created_poll.dart';
import 'package:bluster_mobile/features/discussion/resources/strings.dart';
import 'package:bluster_mobile/features/discussion/ui/tags.dart';
import 'package:bluster_mobile/features/discussion/ui/user_comment.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class DiscussionWindow extends StatefulWidget {
  const DiscussionWindow({super.key});

  @override
  State<DiscussionWindow> createState() => _DiscussionWindowState();
}

class _DiscussionWindowState extends State<DiscussionWindow> {
  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<CreatePostViewModel>(context);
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
              //Todo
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
                    Text(DiscussionStrings.header,
                        style: getTheme().textTheme.titleMedium),
                    Text(DiscussionStrings.main_text_survey,
                        style: getTheme().textTheme.bodyMedium),
                    //ExamplePolls(),
                    PollWidget(
                      options: [
                        PollOption(text: DiscussionStrings.option1),
                        PollOption(text: DiscussionStrings.option2),
                      ],
                    ),
                    //FinishedPollWithAnswer(
                    //  viewModel: viewModel, selectedAnswerIndex: 1),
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
                      viewModel: viewModel,
                    ),
                    Padding(
                      padding:
                          const EdgeInsets.only(top: Dimen.paddingVertical22),
                      child: PostTegs(viewModel: viewModel),
                    ),
                  ])),
        ));
  }
}
