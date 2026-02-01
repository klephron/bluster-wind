import 'package:bluster_mobile/features/discussion/presentation/resources/strings.dart';
import 'package:bluster_mobile/features/discussion/presentation/view_model/discussion_view_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PostTags extends StatefulWidget {
  const PostTags({super.key});

  @override
  State<PostTags> createState() => _PostTagsState();
}

class _PostTagsState extends State<PostTags> {
  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<DiscussionViewModel>(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.bottomLeft,
          child: Text(
            DiscussionStrings.tags,
            style: getTheme().textTheme.bodyMedium,
          ),
        ),
        const SizedBox(height: 5.0),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            border:
                Border.all(width: Dimen.borderWidth, color: AppColors.stroke),
            borderRadius: BorderRadius.circular(Dimen.radius10),
          ),
          child: Padding(
            padding: const EdgeInsets.only(
                top: Dimen.height13, bottom: Dimen.height13, left: 15),
            child: Text(
              viewModel.discussionEntity.tags != null &&
                      viewModel.discussionEntity.tags!.isNotEmpty
                  ? '#${viewModel.discussionEntity.tags!.map((tag) => tag.title).join(' #')}'
                  : 'Нет тегов',
              // TODO не красиво + не надо передавать сюда viewModel, лучше как аргумент теги
              style: getTheme().textTheme.bodyMedium,
            ),
          ),
        )
      ],
    );
  }
}
