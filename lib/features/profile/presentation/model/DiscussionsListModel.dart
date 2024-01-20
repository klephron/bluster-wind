/*
import 'package:bluster_mobile/core/network/dto/profile/discussions_list_response.dart';
import 'package:bluster_mobile/core/ui/post_card/post_card_model.dart';

class DiscussionsListModel {
  int? totalPages;
  int? totalElements;
  int? size;
  List<dynamic> content;
  int? number;
  Map<String, dynamic>? sort;
  Map<String, dynamic>? pageable;
  int? numberOfElements;
  bool? first;
  bool? last;
  bool? empty;

  DiscussionsListModel({
    this.totalPages = 0,
    this.totalElements = 0,
    this.size = 0,
    required this.content,
    this.number = 0,
    this.sort,
    this.pageable,
    this.numberOfElements = 0,
    this.first = false,
    this.last = false,
    this.empty = false
  });

  void updateDiscussionsList(DiscussionsListResponse response) {
    totalPages = response.totalPages ?? totalPages;
    totalElements = response.totalElements ?? totalElements;
    size = response.size ?? size;
    content.addAll(response.content ?? []);
    number = response.number ?? number;
    sort = response.sort ?? sort;
    pageable = response.pageable ?? pageable;
    numberOfElements = response.numberOfElements ?? numberOfElements;
    first = response.first ?? first;
    last = response.last ?? last;
    empty = response.empty ?? empty;
  }

  List<PostCardModel> convertToPostsCardsList() {
    List<PostCardModel> comments = [];

    for (var jsonComment in content) {
      PostCardModel comment = PostCardModel.fromJson(jsonComment);
      if (comment.parentCommentId == null) {
        comments.add(comment);
      }

      if (jsonComment['parentCommentId'] != null) {
        if (totalElements != null) {
          totalElements = totalElements! - 1;
        }
        CommentCardModel parentComment = comments
            .firstWhere((parent) =>
        parent.id == jsonComment['parentCommentId']);
        parentComment.childComments ??= [];
        parentComment.childComments!.add(comment);
      }
    }

    return comments;
  }
}*/