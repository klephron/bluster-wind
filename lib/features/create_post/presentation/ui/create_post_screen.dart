import 'package:bluster_mobile/features/create_post/presentation/view_model/create_post_view_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/features/create_post/presentation/resources/strings.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'poll_style_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'create_poll_widget.dart';
import 'package:provider/provider.dart';

// class CreatePostScreen extends StatefulWidget {
//   const CreatePostScreen({super.key});
//
//   @override
//   State<CreatePostScreen> createState() => _CreatePostScreenState();
// }

class CreatePostScreen extends StatelessWidget {
  const CreatePostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CreatePostViewModel(),
      child: _CreatePostScreen(),
    );
  }
}

class _CreatePostScreen extends StatelessWidget {
  final theme = getTheme();

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<CreatePostViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          CreatePostStrings.createPoll,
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
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: viewModel.isButtonEnabled
                    ? AppColors.red
                    : AppColors.stroke,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(Dimen.radius5),
                ),
                foregroundColor: AppColors.grey,
              ),
              onPressed: viewModel.isButtonEnabled
                  ? () {
                      viewModel.createPost();
                    }
                  : null,
              child: Text(
                CreatePostStrings.next,
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: AppColors.textHint),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
          child: Padding(
        padding:
            const EdgeInsets.symmetric(horizontal: Dimen.paddingHorizontal13),
        child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              TextField(
                  style: theme.textTheme.titleMedium?.copyWith(
                      color: viewModel.selectedPollStyle == -1
                          ? AppColors.black
                          : viewModel.screenColor),
                  maxLines: null,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                      hintText: CreatePostStrings.header,
                      hintStyle: theme.textTheme.titleMedium
                          ?.copyWith(color: AppColors.textHint),
                      border: InputBorder.none,
                      isDense: true),
                  onChanged: (value) {
                    if ((viewModel.discussionTitle.isEmpty &&
                            value.isNotEmpty) ||
                        (viewModel.discussionTitle.isNotEmpty &&
                            value.isEmpty)) {
                      viewModel.discussionTitle = value;
                      viewModel.checkFields();
                    } else {
                      viewModel.discussionTitle = value;
                    }
                  }),
              Padding(
                padding: const EdgeInsets.only(top: 0),
                child: TextField(
                    style: theme.textTheme.bodyMedium,
                    maxLines: null,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                        hintText: CreatePostStrings.mainText,
                        hintStyle: theme.textTheme.bodyMedium
                            ?.copyWith(color: AppColors.textHint),
                        border: InputBorder.none,
                        isDense: true),
                    onChanged: (value) {
                      if ((viewModel.discussionText.isEmpty &&
                              value.isNotEmpty) ||
                          (viewModel.discussionText.isNotEmpty &&
                              value.isEmpty)) {
                        viewModel.discussionText = value;
                        viewModel.checkFields();
                      } else {
                        viewModel.discussionText = value;
                      }
                    }),
              ),
              const CreatePollWidget(),
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Text(
                  CreatePostStrings.pollDesign,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.black,
                  ),
                ),
              ),
              const SizedBox(height: 5),
              const PollStyleWidget(),
              const SizedBox(height: Dimen.height16),
              Text(
                CreatePostStrings.enterTags,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: AppColors.black,
                ),
              ),
              const SizedBox(height: 9),
              Container(
                padding: const EdgeInsets.only(left: 9),
                decoration: BoxDecoration(
                  border: Border.all(
                      width: Dimen.borderWidth, color: viewModel.screenColor),
                  borderRadius: BorderRadius.circular(Dimen.radius10),
                ),
                child: TextField(
                  style: TextStyle(
                      color: viewModel.selectedPollStyle == -1
                          ? AppColors.black
                          : viewModel.screenColor),
                  decoration: InputDecoration(
                    hintText: CreatePostStrings.yourTags,
                    hintStyle: const TextStyle(color: AppColors.textHint),
                    border: InputBorder.none,
                  ),
                  onChanged: (value) {
                    if ((viewModel.hashtags.isEmpty && value.isNotEmpty) ||
                        (viewModel.hashtags.isNotEmpty && value.isEmpty)) {
                      viewModel.hashtags = value;
                      viewModel.checkFields();
                    } else {
                      viewModel.hashtags = value;
                    }
                  },
                ),
              ),
              const SizedBox(height: Dimen.height13),
            ]),
      )),
    );
  }
}
