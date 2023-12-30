import 'package:bluster_mobile/core/ui/post_card/poll_design_color_enum.dart';

class PostCardModel {
  final String name;
  final String title;
  final String text;
  final String createdDate;
  final int commentsAmount;
  final int viewsAmount;
  final int votesAmount;
  final String image;
  final int id;
  final DiscussionDesignColorEnum color;

  PostCardModel({
    required this.id,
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
