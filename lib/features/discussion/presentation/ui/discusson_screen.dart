import 'package:bluster_mobile/core/navigation/NavRoute.dart';
import 'package:bluster_mobile/features/discussion/presentation/resources/strings.dart';
import 'package:bluster_mobile/features/discussion/presentation/ui/comments_widget.dart';
import 'package:bluster_mobile/features/discussion/presentation/ui/created_poll.dart';
import 'package:bluster_mobile/features/discussion/presentation/ui/tags.dart';
import 'package:bluster_mobile/features/discussion/presentation/view_model/discussion_view_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class DiscussionScreen extends StatefulWidget {
  const DiscussionScreen({super.key});

  @override
  State<DiscussionScreen> createState() => _DiscussionScreenState();
}

class _DiscussionScreenState extends State<DiscussionScreen> {
  int discussionId = -1;
  late DiscussionViewModel viewModel;

  List<PollOption> buildPollOptions() {
    final pollOptions =
        viewModel.discussionEntity.poll?.pollPages?.firstOrNull?.pollOptions;
    return pollOptions
            ?.where((option) => option.title?.isNotEmpty ?? false)
            .map((option) =>
                PollOption(text: option.title!, optionId: option.id!))
            .toList() ??
        [];
  }

  @override
  Widget build(BuildContext context) {
    viewModel = Provider.of<DiscussionViewModel>(context);
    discussionId =
        123; //((ModalRoute.of(context)?.settings.arguments ?? <String, dynamic>{}) as Map)["discussionId"];
    viewModel.discussionId = discussionId;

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
      body: RefreshIndicator(
        onRefresh: () => viewModel.refresh(discussionId),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: Dimen.paddingHorizontal13),
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      viewModel.discussionEntity.title ?? "",
                      style: getTheme().textTheme.bodyMedium?.copyWith(
                            color: AppColors.black,
                          ),
                    ),
                    Text(
                      viewModel.discussionEntity.text ?? "",
                      style: getTheme()
                          .textTheme
                          .bodyMedium
                          ?.copyWith(color: AppColors.blackMainText),
                    ),
                    Padding(
                        padding: const EdgeInsets.only(top: 5.0),
                        child: PollWidget(options: buildPollOptions())),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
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
                          viewModel.discussionEntity.poll?.summary?.text ?? "",
                          style: getTheme().textTheme.bodyMedium,
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          DiscussionStrings.comments,
                          style: getTheme().textTheme.bodyMedium,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            viewModel.discussionEntity.countOfComments
                                .toString(),
                            style: getTheme().textTheme.bodySmall,
                          ),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: SvgPicture.asset("assets/arrow_up.svg"),
                          iconSize: 20,
                          splashRadius: Dimen.splashRadius15,
                        ),
                        Text(viewModel.discussionEntity.countLikes.toString(),
                            style: getTheme().textTheme.bodySmall),
                        IconButton(
                          onPressed: () {},
                          icon: SvgPicture.asset("assets/arrow_down.svg"),
                          iconSize: 20,
                          splashRadius: Dimen.splashRadius15,
                        )
                      ],
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.pushNamed(context, NavRoute.comments.name,
                            arguments: {'discussionId': discussionId});
                      },
                      child: const CommentsWidget(),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(top: Dimen.paddingVertical22),
                      child: PostTags(),
                    ),
                    const SizedBox(height: Dimen.height13),
                  ])),
        ),
      ),
    );
  }
}
