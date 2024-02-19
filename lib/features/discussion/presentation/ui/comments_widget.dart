import 'package:bluster_mobile/core/ui/comment_card/comment_card_widget.dart';
import 'package:bluster_mobile/features/discussion/presentation/view_model/discussion_view_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CommentsWidget extends StatefulWidget {
  const CommentsWidget({
    super.key,
  });

  @override
  State<CommentsWidget> createState() => _CommentsWidgetState();
}

class _CommentsWidgetState extends State<CommentsWidget> {
  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<DiscussionViewModel>(context);
    return Container(
      decoration: BoxDecoration(
        border: Border.all(width: Dimen.borderWidth, color: AppColors.stroke),
        borderRadius: BorderRadius.circular(Dimen.radius10),
      ),
      child: Padding(
        padding: const EdgeInsets.only(
            left: Dimen.paddingHorizontal13,
            right: Dimen.paddingHorizontal13,
            top: Dimen.paddingVertical16,
            bottom: Dimen.paddingVertical16),
        child: ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: viewModel.discussionEntity.convertToCommentList().length,
            itemBuilder: (context, index) {
              return CommentCardWidget(
                data: viewModel.discussionEntity.convertToCommentList()[index],
                onReplyPressed: (commentId) {
                  // TODO можно ли нажимать ответить на комментарий из дискусси?
                },
              );
            }),
      ),
    );
  }
}
