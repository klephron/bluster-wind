import 'package:bluster_mobile/core/ui/default_button.dart';
import 'package:bluster_mobile/features/authorization/presentation/view_model/auth_view_model.dart';
import 'package:bluster_mobile/features/discussion/presentation/view_model/voting_view_model.dart';
import 'package:bluster_mobile/features/discussion/resources/strings.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PollWidget extends StatefulWidget {
  final List<PollOption> options;

  PollWidget({required this.options});

  @override
  _PollWidgetState createState() => _PollWidgetState();
}

class _PollWidgetState extends State<PollWidget> {
  String? voteResult;
  int? selectedOption;
  bool voted = false;
  bool showInfo = false;
  String buttonText = 'Проголосовать';

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<VotingViewModel>(context);
    return Container(
      alignment: Alignment.bottomCenter,
      decoration: BoxDecoration(
        border: Border.all(width: Dimen.borderWidth, color: AppColors.stroke),
        borderRadius: BorderRadius.circular(Dimen.radius5),
      ),
      child: Column(
        children: [
          for (int i = 0; i < widget.options.length; i++)
            InkWell(
              onTap: () {
                if (!voted) {
                  setState(() {
                    selectedOption = i;
                    viewModel.pollOptionalId = i;
                  });
                }
              },
              child: Container(
                height: 40,
                width: 333,
                padding: const EdgeInsets.all(8.0),
                margin: const EdgeInsets.symmetric(vertical: 5.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.0),
                  border: Border.all(
                    color: selectedOption == i ? AppColors.red : AppColors.grey,
                    width: 0.75,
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
                            color: selectedOption == i
                                ? AppColors.red
                                : AppColors.grey,
                          )),
                    ),
                    Text(
                      widget.options[i].text,
                      style: getTheme().textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 12.0),
          DefaultButton(
              buttonText: buttonText,
              onPressed: () async {
                if (!voted && selectedOption != null) {
                  setState(() {
                    voted = true;
                    showInfo = true;
                    buttonText = DiscussionStrings.button_text;
                  });
                  await viewModel.voting();
                }
              }),
          const SizedBox(
            height: 8,
          ),
          if (showInfo)
            Text(DiscussionStrings.poll_info,
                style: getTheme().textTheme.bodySmall),
        ],
      ),
    );
  }
}

class PollOption {
  final String text;
  final bool isCorrect;

  PollOption({required this.text, this.isCorrect = false});
}
