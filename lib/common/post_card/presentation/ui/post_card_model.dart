import 'package:bluster_mobile/common/post_card/presentation/ui/poll_design_color_enum.dart';

class PostCardModel {
  final int discussionId;
  final String createdBy;
  final int userId;
  final String title;
  final String text;
  final DateTime? createdDate;
  final int commentsAmount;
  final int viewsAmount;
  final int likesAmount;
  final String image;
  final DiscussionDesignColorEnum color;

  PostCardModel({
    required this.discussionId,
    required this.createdBy,
    required this.userId,
    required this.title,
    required this.text,
    required this.createdDate,
    required this.commentsAmount,
    required this.viewsAmount,
    required this.likesAmount,
    required this.image,
    required this.color
  });
}
