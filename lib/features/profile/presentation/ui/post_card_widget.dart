import 'package:bluster_mobile/features/profile/presentation/model/post_card_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:bluster_mobile/res/values/dimen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'bottom_post_settings.dart';

/*class PostCardWidget extends StatefulWidget {
  final PostCardModel data;

  const PostCardWidget({
    super.key,
    required this.data,
  });

  @override
  State<PostCardWidget> createState() => _PostCardWidgetState();
}

class _PostCardWidgetState extends State<PostCardWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(width: Dimen.borderWidth, color: AppColors.stroke),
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
                const Icon(Icons.account_circle),
                const SizedBox(width: 7.0),
                Text(widget.name,
                    style: getTheme()
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: AppColors.black)),
                const SizedBox(width: 7.0),
                Text(widget.createdDate, style: getTheme().textTheme.bodySmall),
                const Spacer(),
                InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () {},
                  child: const Icon(Icons.more_horiz),
                ),
              ],
            ),
            const SizedBox(height: 5.0),
            Text(
              widget.title,
              style: getTheme().textTheme.titleMedium,
            ),
            const SizedBox(height: 4.0),
            Text(
              widget.text,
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
                      icon: SvgPicture.asset("assets/arrow_up.svg"),
                      splashRadius: Dimen.splashRadius15,
                      onPressed: () {
                        //Todo
                      },
                    ),
                    const SizedBox(width: 9),
                    Text(widget.votesAmount.toString(),
                        style: getTheme().textTheme.bodySmall),
                    const SizedBox(width: 9),
                    IconButton(
                      constraints: const BoxConstraints(),
                      padding: EdgeInsets.zero,
                      icon: SvgPicture.asset("assets/arrow_down.svg"),
                      splashRadius: Dimen.splashRadius15,
                      onPressed: () {
                        //Todo
                      },
                    ),
                  ],
                ),
                const SizedBox(width: 43),
                Row(
                  children: [
                    InkWell(
                      onTap: () {
                        //TODO
                      },
                      child: Container(
                        padding: const EdgeInsets.all(2.0),
                        child: Row(
                          children: <Widget>[
                            SvgPicture.asset("assets/comment_icon.svg"),
                            const SizedBox(width: 4),
                            Text(widget.commentsAmount.toString(),
                                style: getTheme().textTheme.bodySmall),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 42.0),
                    SvgPicture.asset("assets/eye_icon.svg"),
                    const SizedBox(width: 4),
                    Text(widget.viewsAmount.toString(),
                        style: getTheme().textTheme.bodySmall),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}*/

class PostCardWidget extends StatelessWidget {
  final PostCardModel data;

  const PostCardWidget({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(width: Dimen.borderWidth, color: AppColors.stroke),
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
                const Icon(Icons.account_circle),
                const SizedBox(width: 7.0),
                Text(data.name,
                    style: getTheme()
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: AppColors.black)),
                const SizedBox(width: 7.0),
                Text(data.createdDate, style: getTheme().textTheme.bodySmall),
                const Spacer(),
                InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (context) => BottomPostSettings(
                        onBlockUser: () {
                          // Todo
                          debugPrint("block");
                        },
                        onReport: () {
                          // Todo
                          debugPrint("report");
                        },
                        onHidePost: () {
                          // Todo
                          debugPrint("hide");
                        },
                        onSubscribe: () {
                          // Todo
                          debugPrint("sub");
                        },
                      ),
                    );
                  },
                  child: const Icon(Icons.more_horiz),
                ),
              ],
            ),
            const SizedBox(height: 5.0),
            Text(
              data.title,
              style: getTheme().textTheme.titleMedium,
            ),
            const SizedBox(height: 4.0),
            Text(
              data.text,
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
                      icon: SvgPicture.asset("assets/arrow_up.svg"),
                      splashRadius: Dimen.splashRadius15,
                      onPressed: () {
                        //Todo
                      },
                    ),
                    const SizedBox(width: 9),
                    Text(data.votesAmount.toString(),
                        style: getTheme().textTheme.bodySmall),
                    const SizedBox(width: 9),
                    IconButton(
                      constraints: const BoxConstraints(),
                      padding: EdgeInsets.zero,
                      icon: SvgPicture.asset("assets/arrow_down.svg"),
                      splashRadius: Dimen.splashRadius15,
                      onPressed: () {
                        //Todo
                      },
                    ),
                  ],
                ),
                const SizedBox(width: 43),
                Row(
                  children: [
                    InkWell(
                      onTap: () {
                        //TODO
                      },
                      child: Container(
                        padding: const EdgeInsets.all(2.0),
                        child: Row(
                          children: <Widget>[
                            SvgPicture.asset("assets/comment_icon.svg"),
                            const SizedBox(width: 4),
                            Text(data.commentsAmount.toString(),
                                style: getTheme().textTheme.bodySmall),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 42.0),
                    SvgPicture.asset("assets/eye_icon.svg"),
                    const SizedBox(width: 4),
                    Text(data.viewsAmount.toString(),
                        style: getTheme().textTheme.bodySmall),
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
