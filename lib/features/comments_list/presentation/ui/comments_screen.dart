import 'package:bluster_mobile/core/ui/comment_card/comment_card_model.dart';
import 'package:bluster_mobile/core/ui/comment_card/comment_card_widget.dart';
import 'package:bluster_mobile/features/comments_list/presentation/resources/strings.dart';
import 'package:bluster_mobile/features/comments_list/presentation/view_model/comments_list_view_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class CommentsListScreen extends StatefulWidget {
  final int discussionId;

  const CommentsListScreen({super.key,
    required this.discussionId});

  @override
  State<CommentsListScreen> createState() => _CommentsListScreenState();
}

class _CommentsListScreenState extends State<CommentsListScreen> {
  final theme = getTheme();

  @override
  void initState() {
    Provider.of<CommentsListViewModel>(context, listen: false).getComments(widget.discussionId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<CommentsListViewModel>(context);

    return Scaffold(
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
              //Todo
            },
          ),
        ),
        body: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  height: Dimen.borderWidth,
                  width: double.infinity,
                  color: AppColors.stroke,
                ),
                Padding(
                    padding: const EdgeInsets.only(
                        left: 30.0, right: 28.0, top: 18.0, bottom: 14.0),
                    child: Column(
                      children: [
                        CommentCardWidget(
                          data: CommentCardModel(
                              image: "",
                              name: "Имя",
                              createdDate: "1 день",
                              text:
                              "dfkljafk fkalsk fjfk lasjkl fjlksa kjfjlsa flkasl fjlkasjk fkalsjkl fjajskl fjlksaj fklsajk fjlajs"),
                        ),
                        CommentCardWidget(
                          data: CommentCardModel(
                              image: "",
                              name: "Имя",
                              createdDate: "1 день",
                              text:
                              "dfkljafk fkalsk fjfk lasjkl fjlksa kjfjlsa flkasl fjlkasjk fkalsjkl fjajskl fjlksaj fklsajk fjlajs"),
                        ),
                        CommentCardWidget(
                          data: CommentCardModel(
                              image: "",
                              name: "Имя",
                              createdDate: "1 день",
                              text:
                              "dfkljafk fkalsk fjfk lasjkl fjlksa kjfjlsa flkasl fjlkasjk fkalsjkl fjajskl fjlksaj fklsajk fjlajs"),
                        ),
                      ],
                    )),
              ],
            )));
  }
}
