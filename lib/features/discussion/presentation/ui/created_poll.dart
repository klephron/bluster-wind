import 'package:bluster_mobile/core/ui/default_button.dart';
import 'package:bluster_mobile/core/ui/poll_design_color_enum.dart';
import 'package:bluster_mobile/features/discussion/presentation/resources/strings.dart';
import 'package:bluster_mobile/features/discussion/presentation/view_model/discussion_view_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PollWidget extends StatefulWidget {
  final List<PollOption> options;

  const PollWidget({super.key, required this.options});

  @override
  State<PollWidget> createState() => _PollWidgetState();
}

class _PollWidgetState extends State<PollWidget> {
  int? selectedOption;
  bool voted = false;
  bool showInfo = false;
  String buttonText = DiscussionStrings.vote;

  @override
  Widget build(BuildContext context) {
    DiscussionViewModel viewModel = Provider.of<DiscussionViewModel>(context);
    Color color = getEnumColorFromString(
            viewModel.discussionEntity.discussionDesign ?? DiscussionDesignColorEnum.BLACK.name).color;
    if (color == AppColors.moodGreen){
      color = AppColors.green;
    }
    if (viewModel.isPollEnded) {
      showInfo = true;
      voted = true;
      buttonText = DiscussionStrings.showResults;
    }
    if (!(viewModel.discussionEntity.poll?.voteInfo?.voteOptions?.isEmpty ??
        true)) {
      showInfo = true;
      voted = true;
      buttonText = DiscussionStrings.showResults;
      int option =
          viewModel.discussionEntity.poll?.voteInfo?.voteOptions?.first.id ??
              -1;
      selectedOption = option;
      viewModel.selectedPollOption = option;
    }
    return Container(
      alignment: Alignment.bottomCenter,
      decoration: BoxDecoration(
        border: Border.all(
            width: Dimen.borderWidth,
            color: color),
        borderRadius: BorderRadius.circular(Dimen.radius5),
      ),
      padding: const EdgeInsets.all(18.0),
      child: Column(
        children: [
          for (int i = 0; i < widget.options.length; i++)
            Column(
              children: [
                InkWell(
                  onTap: () {
                    if (!voted) {
                      setState(() {
                        selectedOption = widget.options[i].optionId;
                        viewModel.selectedPollOption =
                            widget.options[i].optionId;
                      });
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(Dimen.radius10),
                      border: Border.all(
                        color: selectedOption == widget.options[i].optionId
                            ? AppColors.red
                            : AppColors.stroke,
                        width: Dimen.borderWidth,
                      ),
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                              left: Dimen.paddingHorizontal8,
                              right: Dimen.paddingHorizontal8),
                          child: Container(
                              width: 16,
                              height: 16,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color:
                                    selectedOption == widget.options[i].optionId
                                        ? AppColors.red
                                        : AppColors.grey,
                              )),
                        ),
                        Expanded(
                          child: Text(
                            widget.options[i].text,
                            style: getTheme().textTheme.bodyMedium,
                            maxLines: null,
                            textAlign: TextAlign.justify,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10.0)
              ],
            ),
          if (selectedOption != null || viewModel.isPollEnded)
            Column(children: [
              const SizedBox(height: 12.0),
              DefaultButton(
                  buttonText: buttonText,
                  onPressed: () async {
                    if (!voted && selectedOption != null) {
                      setState(() {
                        voted = true;
                        showInfo = true;
                        buttonText = DiscussionStrings.showResults;
                      });
                      await viewModel.voteInPoll();
                    } else {
                      // TODO navigate to results
                    }
                  }),
              const SizedBox(
                height: 8,
              ),
            ]),
          if (showInfo)
            Text(DiscussionStrings.pollInfo,
                style: getTheme().textTheme.bodySmall),
        ],
      ),
    );
  }
}

class PollOption {
  final String text;
  final int optionId;

  PollOption({required this.text, required this.optionId});
}
