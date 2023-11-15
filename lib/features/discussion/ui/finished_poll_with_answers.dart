import 'package:bluster_mobile/core/ui/default_button.dart';
import 'package:bluster_mobile/features/create_post/presentation/view_model/create_post_view_model.dart';
import 'package:bluster_mobile/features/discussion/resources/strings.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';

class FinishedPollWithAnswer extends StatefulWidget {
  final CreatePostViewModel viewModel;
  final int selectedAnswerIndex;
  const FinishedPollWithAnswer(
      {Key? key, required this.viewModel, required this.selectedAnswerIndex})
      : super(key: key);

  @override
  _FinishedPollWithAnswerState createState() => _FinishedPollWithAnswerState();
}

class _FinishedPollWithAnswerState extends State<FinishedPollWithAnswer> {
  int? currentIndex;

  @override
  void initState() {
    super.initState();
    currentIndex = widget.selectedAnswerIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(
          left: Dimen.paddingHorizontal16,
          right: Dimen.paddingHorizontal16,
          top: Dimen.paddingVertical8),
      margin: const EdgeInsets.only(top: Dimen.paddingVertical8),
      decoration: BoxDecoration(
        border: Border.all(
            width: Dimen.borderWidth, color: widget.viewModel.screenColor),
        borderRadius: BorderRadius.circular(Dimen.radius10),
      ),
      child: ListView(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        children: [
          for (int i = 0; i < widget.viewModel.pollOptions.length; i++)
            Container(
              height: 33,
              width: 303,
              margin: const EdgeInsets.only(top: Dimen.paddingVertical8),
              decoration: BoxDecoration(
                border: Border.all(
                    width: (i == currentIndex)
                        ? Dimen.borderWidth + 1
                        : Dimen.borderWidth,
                    color: (i == currentIndex)
                        ? AppColors.red
                        : widget.viewModel.screenColor),
                borderRadius: BorderRadius.circular(Dimen.radius5),
              ),
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: (i == currentIndex)
                              ? AppColors.red
                              : widget.viewModel.screenColor),
                    ),
                  ),
                  Text(widget.viewModel.pollOptions[i].title,
                      style: getTheme()
                          .textTheme
                          .bodyMedium), //Пока не написаны варианты ответов, т.к. у pollOption пустые строки
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 15.0),
            child: Align(
                alignment: Alignment.center,
                child: Column(
                  children: [
                    DefaultButton(
                        buttonText: DiscussionStrings.button_text,
                        onPressed: () {}),
                    Text(DiscussionStrings.poll_info,
                        style: getTheme().textTheme.bodySmall),
                  ],
                )),
          ),
        ],
      ),
    );
  }
}
