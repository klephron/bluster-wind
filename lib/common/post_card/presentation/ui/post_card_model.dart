import 'package:bluster_mobile/common/post_card/presentation/ui/poll_design_color_enum.dart';

class PostCardModel {
  final int discussionId;
  final String name;
  final String title;
  final String text;
  final DateTime createdDate;
  final int commentsAmount;
  final int viewsAmount;
  final int votesAmount;
  final String image;
  final DiscussionDesignColorEnum color;

  PostCardModel({
    required this.discussionId,
    required this.name,
    required this.title,
    required this.text,
    required this.createdDate,
    required this.commentsAmount,
    required this.viewsAmount,
    required this.votesAmount,
    required this.image,
    required this.color
  });
}
