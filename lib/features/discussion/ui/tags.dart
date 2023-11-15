import 'package:bluster_mobile/features/create_post/presentation/view_model/create_post_view_model.dart';
import 'package:bluster_mobile/features/discussion/resources/strings.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';

class PostTegs extends StatefulWidget {
  final CreatePostViewModel viewModel;
  const PostTegs({super.key, required this.viewModel});

  @override
  State<PostTegs> createState() => _PostTegsState();
}

class _PostTegsState extends State<PostTegs> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.bottomLeft,
          child: Text(
            DiscussionStrings.tags,
            style: getTheme().textTheme.bodyMedium,
          ),
        ),
        Container(
          decoration: BoxDecoration(
            border: Border.all(
                width: Dimen.borderWidth, color: widget.viewModel.screenColor),
            borderRadius: BorderRadius.circular(Dimen.radius10),
          ),
          child: Padding(
            padding: const EdgeInsets.only(
                top: Dimen.height13, bottom: Dimen.height13, right: 110),
            child: Text(
              DiscussionStrings.tags_string,
              style: getTheme().textTheme.bodyMedium,
            ),
          ),
        )
      ],
    );
  }
}
