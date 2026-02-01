import 'package:bluster_mobile/core/ui/comment_card/comment_card_model.dart';
import 'package:bluster_mobile/core/ui/comment_card/comment_card_widget.dart';
import 'package:bluster_mobile/core/ui/scroll_pagination/scroll_pagination_widget.dart';
import 'package:bluster_mobile/features/comments_list/domain/entity/comment_entity.dart';
import 'package:bluster_mobile/features/comments_list/presentation/resources/strings.dart';
import 'package:bluster_mobile/features/comments_list/presentation/view_model/comments_list_view_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class CommentsListScreen extends StatefulWidget {
  const CommentsListScreen({super.key});

  @override
  State<CommentsListScreen> createState() => _CommentsListScreenState();
}

class _CommentsListScreenState extends State<CommentsListScreen> {
  final theme = getTheme();
  late TextEditingController textFieldController;

  @override
  void initState() {
    textFieldController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    textFieldController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<CommentsListViewModel>(context);
    final discussionId = ((ModalRoute.of(context)?.settings.arguments ?? <String, dynamic>{}) as Map)["discussionId"];

    return Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          title: Text(
            CommentsListStrings.comments,
            style: theme.textTheme.bodyMedium,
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
        body: Column(
          children: [
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async => viewModel.refresh(discussionId),
                child: Stack(
                  children: [
                    ScrollPaginationWidget<CommentCardModel>(
                        scrollController: ScrollController(),
                        onLastPage: () {},
                        fetchData: () => viewModel.getComments(discussionId),
                        increasePage: () {
                          viewModel.page++;
                        },
                        totalElements: viewModel.commentsModel.totalElements ?? 0,
                        content: viewModel.commentsCardModel,
                        isMainScroll: true,
                        itemBuilder: (data, index) {
                          return Container(
                              padding: const EdgeInsets.only(
                                  left: 30.0, right: 28.0, top: 18.0),
                              child: CommentCardWidget(
                                data: data,
                                onReplyPressed: (commentId) {
                                  viewModel.commentIdToReply = commentId;
                                },
                              ));
                        }),
                    if (viewModel.commentsModel.totalElements == 0)
                      Center(
                        child: Text(CommentsListStrings.noComments,
                            style: getTheme()
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: AppColors.grey)),
                      ),
                  ],
                ),
              ),
            ),

            Container(
              height: Dimen.borderWidth,
              width: double.infinity,
              color: AppColors.stroke,
            ),
            Row(
              children: [
                const SizedBox(width: 14.0),
                InkWell(
                  onTap: () {},
                  child: Container(
                    margin: const EdgeInsets.all(2),
                    width: 26.0,
                    height: 26.0,
                    decoration: BoxDecoration(
                      border: Border.all(
                          width: Dimen.borderWidth, color: AppColors.stroke),
                      borderRadius: BorderRadius.circular(Dimen.radius5),
                      color: AppColors.white,
                    ),
                    child: const Icon(
                      Icons.add,
                      color: AppColors.stroke,
                      size: 19.0,
                    ),
                  ),
                ),
                const SizedBox(width: 9.0),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(top: 13.0, bottom: 13.0),
                    padding: const EdgeInsets.only(left: 9),
                    decoration: BoxDecoration(
                        border: Border.all(
                            width: Dimen.borderWidth, color: AppColors.stroke),
                        borderRadius: BorderRadius.circular(Dimen.radius5),
                        color: AppColors.textFieldBackground),
                    child: TextField(
                      controller: textFieldController,
                      maxLines: null,
                      textCapitalization: TextCapitalization.sentences,
                      style: const TextStyle(color: AppColors.black),
                      decoration: InputDecoration(
                        isDense: true,
                        hintText: CommentsListStrings.yourComments,
                        hintStyle: const TextStyle(color: AppColors.textHint),
                        border: InputBorder.none,
                      ),
                      onChanged: (value) {
                        viewModel.commentField = value;
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 9.0),
                InkWell(
                  onTap: () {
                    viewModel.comment(
                        CommentEntityRequest(
                          text: viewModel.commentField,
                          parentCommentId: viewModel.commentIdToReply,
                        ),
                        discussionId);
                    viewModel.commentField = "";  //очистка поля ввода
                    textFieldController.clear();
                    viewModel.commentIdToReply = null;  //очистка id комментария на который отвечаешь
                    viewModel.refresh(discussionId);
                    FocusScope.of(context).unfocus();  //закрытие клавиатуры
                  },
                  child: Container(
                      alignment: Alignment.center,
                      margin: const EdgeInsets.all(2),
                      width: 26.0,
                      height: 26.0,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(Dimen.radius5),
                        color: AppColors.red,
                      ),
                      child: SvgPicture.asset("assets/arrow_up.svg",
                          colorFilter: const ColorFilter.mode(
                              AppColors.white, BlendMode.srcIn))),
                ),
                const SizedBox(width: 13.0),
              ],
            ),
          ],
        ));
  }
}
