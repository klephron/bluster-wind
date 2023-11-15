
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';

class PostCardWidget extends StatefulWidget {
  final String name;
  final String title;
  final String text;
  final String createdDate;
  final int commentsAmount;
  final int viewsAmount;
  final int votesAmount;
  final String image;

  const PostCardWidget({
    super.key,
    required this.name,
    required this.title,
    required this.text,
    required this.createdDate,
    required this.commentsAmount,
    required this.viewsAmount,
    required this.votesAmount,
    required this.image
  });

  @override
  State<PostCardWidget> createState() => _PostCardWidgetState();
}

class _PostCardWidgetState extends State<PostCardWidget> {

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
            width: Dimen.borderWidth, color: AppColors.stroke),
        borderRadius: BorderRadius.circular(Dimen.radius5),
      ),
      child: Padding(
        padding: const EdgeInsets.only(
          top: 15,
          left: 15,
          right: 16,
          bottom: 18
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.account_circle),
                const SizedBox(width: 8.0),
                Text(widget.name),
                const Spacer(),
                const Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: 8.0),
            Text(
              widget.title,
              style: getTheme().textTheme.titleMedium,
            ),
            SizedBox(height: 8.0),
            Text(
              widget.text,
              style: TextStyle(fontSize: 14.0),
            ),
            SizedBox(height: 16.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.arrow_upward),
                    Text('123'),
                    Icon(Icons.arrow_downward),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.comment),
                    Text('456'),
                    SizedBox(width: 16.0),
                    Icon(Icons.visibility),
                    Text('789'),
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
