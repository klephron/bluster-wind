import 'package:bluster_mobile/common/post_card/presentation/resources/post_card_strings.dart';
import 'package:bluster_mobile/common/post_card/presentation/ui/reaction_enum.dart';
import 'package:bluster_mobile/common/post_card/presentation/ui/post_card_model.dart';
import 'package:bluster_mobile/common/post_card/presentation/view_model/post_card_view_model.dart';
import 'package:bluster_mobile/core/navigation/NavRoute.dart';
import 'package:bluster_mobile/core/navigation/arguments/discussion_args.dart';
import 'package:bluster_mobile/core/navigation/arguments/profile_args.dart';
import 'package:bluster_mobile/core/ui/bottom_post_settings.dart';
import 'package:bluster_mobile/common/post_card/presentation/ui/poll_design_color_enum.dart';
import 'package:bluster_mobile/common/post_card/domain/entity/report_discussion_entity.dart';
import 'package:bluster_mobile/core/ui/snackbar_message.dart';
import 'package:bluster_mobile/features/profile/presentation/resources/account_type.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class PostCardWidget extends StatefulWidget {
  final PostCardModel data;
  final Function onCommentsPressed;

  const PostCardWidget(
      {super.key, required this.data, required this.onCommentsPressed});

  @override
  State<PostCardWidget> createState() => _PostCardWidgetState();
}

class _PostCardWidgetState extends State<PostCardWidget> {
  late PostCardViewModel viewModel;

  @override
  void initState() {
    viewModel = Provider.of<PostCardViewModel>(context, listen: false);
    super.initState();
  }

  void showError() {
    showMessage(PostCardStrings.cantFollowYourself, context);
  }

  @override
  Widget build(BuildContext context) {
    viewModel = Provider.of<PostCardViewModel>(context);

    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, NavRoute.discussion.name,
            arguments: DiscussionArgs(discussionId: widget.data.discussionId));
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
              width: Dimen.borderWidth,
              color: widget.data.color == DiscussionDesignColorEnum.GREEN
                  ? AppColors.green
                  : widget.data.color.color),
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
                  InkWell(
                    onTap: () {
                      Navigator.pushNamed(context, NavRoute.profile.name,
                          arguments: ProfileArgs(
                              accountType: widget.data.createdBy == "me"
                                  ? AccountType.mine
                                  : AccountType.other,
                              userId: widget.data.userId));
                    },
                    child: Row(
                      children: [
                        const Icon(Icons.account_circle),
                        const SizedBox(width: 7.0),
                        Text(widget.data.createdBy,
                            style: getTheme()
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: AppColors.black)),
                        const SizedBox(width: 7.0),
                      ],
                    ),
                  ),
                  Text(widget.data.createdDate?.toString() ?? "",
                      style: getTheme().textTheme.bodySmall),
                  const Spacer(),
                  InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (context) =>
                            BottomPostSettings(
                              onBlockUser: () {
                                // Todo
                                debugPrint("block");
                              },
                              onReport: () {
                                viewModel.reportDiscussion(
                                    widget.data.discussionId,
                                    ReportDiscussionEntity(
                                      userId: widget.data.userId,
                                      reportCause: "SPAM",
                                      discussionId: widget.data.discussionId,
                                      description: "SPAM",
                                      date: DateTime
                                          .now()
                                          .millisecondsSinceEpoch
                                          .toDouble(),
                                    )); //TODO исправить ввод description репорта
                                Navigator.of(context).pop();
                              },
                              onHidePost: () {
                                // Todo
                                debugPrint("hide");
                              },
                              onFollow: () async {
                                Navigator.of(context).pop();
                                await viewModel.followUser(widget.data.userId);
                                if (viewModel.isErrorFollow) {
                                  showError();
                                  viewModel.isErrorFollow = false;
                                }
                              },
                            ),
                      );
                    },
                    child: const Icon(Icons.more_horiz),
                  ),
                ],
              ),
              const SizedBox(height: 5.0),
              Text(widget.data.title,
                  style: getTheme().textTheme.titleMedium?.copyWith(
                      color:
                      widget.data.color == DiscussionDesignColorEnum.GREEN
                          ? AppColors.green
                          : widget.data.color.color)),
              const SizedBox(height: 4.0),
              Text(
                widget.data.text,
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
                          colorFilter: ColorFilter.mode(
                              widget.data.color.color, BlendMode.srcIn),
                        ),
                        splashRadius: Dimen.splashRadius15,
                        onPressed: () async {
                          await viewModel.reactDiscussion(
                              widget.data.discussionId, ReactionEnum.UPVOTE);
                        },
                      ),
                      const SizedBox(width: 9),
                      Text(
                        widget.data.likesAmount.toString(),
                        style: getTheme()
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: widget.data.color.color),
                      ),
                      const SizedBox(width: 9),
                      IconButton(
                        constraints: const BoxConstraints(),
                        padding: EdgeInsets.zero,
                        icon: SvgPicture.asset(
                          "assets/arrow_down.svg",
                          colorFilter: ColorFilter.mode(
                              widget.data.color.color, BlendMode.srcIn),
                        ),
                        splashRadius: Dimen.splashRadius15,
                        onPressed: () {
                          viewModel.reactDiscussion(
                              widget.data.discussionId, ReactionEnum.DOWNVOTE);
                        },
                      ),
                    ],
                  ),
                  const SizedBox(width: 43),
                  Row(
                    children: [
                      InkWell(
                        onTap: () {
                          widget.onCommentsPressed(widget.data.discussionId);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(2.0),
                          child: Row(
                            children: <Widget>[
                              SvgPicture.asset(
                                "assets/comment_icon.svg",
                                colorFilter: ColorFilter.mode(
                                    widget.data.color.color, BlendMode.srcIn),
                              ),
                              const SizedBox(width: 4),
                              Text(widget.data.commentsAmount.toString(),
                                  style:
                                  getTheme().textTheme.bodySmall?.copyWith(
                                    color: widget.data.color.color,
                                  )),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 42.0),
                      SvgPicture.asset("assets/eye_icon.svg",
                          colorFilter: ColorFilter.mode(
                              widget.data.color.color, BlendMode.srcIn)),
                      const SizedBox(width: 4),
                      Text(widget.data.viewsAmount.toString(),
                          style: getTheme()
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: widget.data.color.color)),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
