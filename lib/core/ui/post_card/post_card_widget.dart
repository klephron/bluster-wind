import 'package:bluster_mobile/core/ui/bottom_post_settings.dart';
import 'package:bluster_mobile/core/ui/post_card/ReactionEnum.dart';
import 'package:bluster_mobile/core/ui/post_card/post_card_model.dart';
import 'package:bluster_mobile/core/ui/post_card/poll_design_color_enum.dart';
import 'package:bluster_mobile/domain/entity/report/report_discussion_entity.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PostCardWidget extends StatelessWidget {
  final PostCardModel data;
  final Function onCommentsPressed;
  final Function onReactPressed;
  final Function onReportPressed;
  final Function onFollowPressed;

  const PostCardWidget(
      {super.key,
      required this.data,
      required this.onCommentsPressed,
      required this.onReactPressed,
      required this.onReportPressed,
      required this.onFollowPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
            width: Dimen.borderWidth,
            color: data.color == DiscussionDesignColorEnum.GREEN
                ? AppColors.green
                : data.color.color),
        borderRadius: BorderRadius.circular(Dimen.radius5),
      ),
      child: Padding(
        padding:
            const EdgeInsets.only(top: 15, left: 15, right: 16, bottom: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.account_circle),
                const SizedBox(width: 7.0),
                Text(data.name,
                    style: getTheme()
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: AppColors.black)),
                const SizedBox(width: 7.0),
                Text(data.createdDate.toString(),
                    style: getTheme().textTheme.bodySmall),
                const Spacer(),
                InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (context) => BottomPostSettings(
                        onBlockUser: () {
                          // Todo
                          debugPrint("block");
                        },
                        onReport: () {
                          onReportPressed(
                              data.discussionId,
                              ReportDiscussionEntity(
                                userId: /*data.userId*/ 3, // TODO !!! пришлет сервер id пользователя
                                reportCause: "SPAM",
                                discussionId: data.discussionId,
                                description: "SPAM",
                                date: DateTime.now()
                                    .millisecondsSinceEpoch
                                    .toDouble(),
                              )); //TODO исправить ввод description репорта
                        },
                        onHidePost: () {
                          // Todo
                          debugPrint("hide");
                        },
                        onSubscribe: () {
                          onFollowPressed(/*data.userId*/
                              3); // TODO !!! пришлет сервер id пользователя
                        },
                      ),
                    );
                  },
                  child: const Icon(Icons.more_horiz),
                ),
              ],
            ),
            const SizedBox(height: 5.0),
            Text(data.title,
                style: getTheme().textTheme.titleMedium?.copyWith(
                    color: data.color == DiscussionDesignColorEnum.GREEN
                        ? AppColors.green
                        : data.color.color)),
            const SizedBox(height: 4.0),
            Text(
              data.text,
              style: getTheme()
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.blackDiscussionText),
            ),
            const SizedBox(height: 12.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconButton(
                      constraints: const BoxConstraints(),
                      padding: EdgeInsets.zero,
                      icon: SvgPicture.asset(
                        "assets/arrow_up.svg",
                        colorFilter:
                            ColorFilter.mode(data.color.color, BlendMode.srcIn),
                      ),
                      splashRadius: Dimen.splashRadius15,
                      onPressed: () {
                        onReactPressed(data.discussionId, ReactionEnum.UPVOTE);
                      },
                    ),
                    const SizedBox(width: 9),
                    Text(
                      data.votesAmount.toString(),
                      style: getTheme()
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: data.color.color),
                    ),
                    const SizedBox(width: 9),
                    IconButton(
                      constraints: const BoxConstraints(),
                      padding: EdgeInsets.zero,
                      icon: SvgPicture.asset(
                        "assets/arrow_down.svg",
                        colorFilter:
                            ColorFilter.mode(data.color.color, BlendMode.srcIn),
                      ),
                      splashRadius: Dimen.splashRadius15,
                      onPressed: () {
                        onReactPressed(
                            data.discussionId, ReactionEnum.DOWNVOTE);
                      },
                    ),
                  ],
                ),
                const SizedBox(width: 43),
                Row(
                  children: [
                    InkWell(
                      onTap: () {
                        onCommentsPressed(data.discussionId);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(2.0),
                        child: Row(
                          children: <Widget>[
                            SvgPicture.asset(
                              "assets/comment_icon.svg",
                              colorFilter: ColorFilter.mode(
                                  data.color.color, BlendMode.srcIn),
                            ),
                            const SizedBox(width: 4),
                            Text(data.commentsAmount.toString(),
                                style: getTheme().textTheme.bodySmall?.copyWith(
                                      color: data.color.color,
                                    )),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 42.0),
                    SvgPicture.asset("assets/eye_icon.svg",
                        colorFilter: ColorFilter.mode(
                            data.color.color, BlendMode.srcIn)),
                    const SizedBox(width: 4),
                    Text(data.viewsAmount.toString(),
                        style: getTheme()
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: data.color.color)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
