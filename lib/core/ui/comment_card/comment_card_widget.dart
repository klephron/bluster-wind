import 'package:bluster_mobile/core/ui/comment_card/comment_card_model.dart';
import 'package:bluster_mobile/res/values/app_colors.dart';
import 'package:bluster_mobile/res/values/app_theme.dart';
import 'package:flutter/material.dart';

class CommentCardWidget extends StatelessWidget {
  final CommentCardModel data;

  const CommentCardWidget({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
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
                // Todo всплывашка внизу экрана с параметрами комментария(как в post_card_widget)
              },
              child: const Icon(Icons.more_horiz),
            ),
          ],
        ),
        const SizedBox(height: 5.0),
        Text(
          data.text,
          style: getTheme().textTheme.titleMedium,
        ),
        InkWell(
          onTap: () {
            
          },
          child: Text("Ответить", style: getTheme().textTheme.bodySmall),
        ),
        if (data.childComments != null)
          ListView.builder(
              padding: const EdgeInsets.only(
                  left: 21.0, top: 18.0, bottom: 14.0),
              itemCount: data.childComments?.length,
              itemBuilder: (context, index) {
                return CommentCardWidget(data: data.childComments![index]);
              }),
      ],
    );
  }
}
