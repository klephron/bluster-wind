import 'package:bluster_mobile/features/discussion/presentation/resources/strings.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';

class PostTegs extends StatefulWidget {
  const PostTegs({super.key});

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
            border: Border.all(width: Dimen.borderWidth, color: AppColors.grey),
            borderRadius: BorderRadius.circular(Dimen.radius10),
          ),
          child: Padding(
            padding: const EdgeInsets.only(
                top: Dimen.height13,
                bottom: Dimen.height13,
                right: 100,
                left: 15),
            child: Text(
              "DiscussionStrings .tags_ string",
              style: getTheme().textTheme.bodyMedium,
            ),
          ),
        )
      ],
    );
  }
}
