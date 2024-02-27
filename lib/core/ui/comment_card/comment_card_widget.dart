import 'package:bluster_mobile/core/navigation/NavRoute.dart';
import 'package:bluster_mobile/core/navigation/arguments/profile_args.dart';
import 'package:bluster_mobile/core/ui/comment_card/comment_card_model.dart';
import 'package:bluster_mobile/features/profile/presentation/resources/account_type.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';

class CommentCardWidget extends StatelessWidget {
  final CommentCardModel data;
  final Function(int) onReplyPressed;
  final bool? showReplyButton;

  const CommentCardWidget({
    super.key,
    required this.data,
    required this.onReplyPressed,
    this.showReplyButton = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, NavRoute.profile.name, arguments: ProfileArgs(
                    accountType: data.createdBy == "me"
                        ? AccountType.mine
                        : AccountType.other,
                    userId: data.userId));
              },
              child: Row(
                children: [
                  const Icon(Icons.account_circle),
                  const SizedBox(width: 7.0),
                  Text(data.createdBy ?? "Unknown",
                      style: getTheme()
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: AppColors.black)),
                  const SizedBox(width: 7.0),
                ],
              ),
            ),
            Text(data.createdDate ?? "", style: getTheme().textTheme.bodySmall),
            const Spacer(),
            InkWell(
              customBorder: const CircleBorder(),
              onTap: () {
                // Todo всплывашка внизу экрана с параметрами комментария(как в post_card_widget)
              },
              child: const Icon(Icons.more_horiz),
            ),
          ],
        ),
        const SizedBox(height: 5.0),
        Text(
          data.text,
          style: getTheme().textTheme.titleMedium,
        ),
        const SizedBox(height: Dimen.height5),
        if (showReplyButton == true)
          InkWell(
            onTap: () {
              onReplyPressed(data.id);
            },
            child: Text("Ответить", style: getTheme().textTheme.bodySmall),
          ),
        if (data.childComments != null && data.childComments!.isNotEmpty)
          const SizedBox(height: 10.0),
        ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.only(left: 21.0),
            itemCount: data.childComments?.length ?? 0,
            itemBuilder: (context, index) {
              return CommentCardWidget(
                data: data.childComments![index],
                onReplyPressed: (commentId) {
                  onReplyPressed(data.childComments![index].id);
                },
                showReplyButton: showReplyButton,
              );
            }),
      ],
    );
  }
}
