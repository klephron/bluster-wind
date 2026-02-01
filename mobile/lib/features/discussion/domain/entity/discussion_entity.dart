import 'package:bluster_mobile/core/ui/comment_card/comment_card_model.dart';

class DiscussionEntity {
  int? discussionId;
  String? title;
  String? text;
  String? createdBy;
  int? userId;
  String? createdDate;
  String? discussionDesign;
  bool? isPollInside;
  List<Tag>? tags;
  int? countLikes;
  int? countOfComments;
  List<Comment>? comments;
  int? watchCount;
  Poll? poll;

  DiscussionEntity({
    this.discussionId,
    this.title,
    this.text,
    this.createdBy,
    this.userId,
    this.createdDate,
    this.discussionDesign,
    this.isPollInside,
    this.tags,
    this.countLikes,
    this.countOfComments,
    this.comments,
    this.watchCount,
    this.poll});

  void updateDiscussionEntity(DiscussionEntity entity) {
    discussionId = entity.discussionId ?? discussionId;
    title = entity.title ?? title;
    text = entity.text ?? text;
    createdBy = entity.createdBy ?? createdBy;
    userId = entity.userId ?? userId;
    createdDate = entity.createdDate ?? createdDate;
    discussionDesign = entity.discussionDesign ?? discussionDesign;
    isPollInside = entity.isPollInside ?? isPollInside;
    tags = entity.tags ?? tags;
    countLikes = entity.countLikes ?? countLikes;
    countOfComments = entity.countOfComments ?? countOfComments;
    comments = entity.comments ?? comments;
    watchCount = entity.watchCount ?? watchCount;
    poll = entity.poll ?? poll;
  }

  List<CommentCardModel> convertToCommentList() {
    List<CommentCardModel> commentsList = [];

    if (comments != null) {
      for (var comment in comments!) {
        var defaultComment = CommentCardModel(
            id: comment.id ?? 0,
            text: comment.text ?? "",
            parentCommentId: comment.parentCommentId,
            userId: comment.userId,
            countLikes: comment.countLikes,
            countDislikes: comment.countDislikes,
            createdBy: comment.createdBy ?? "Unknown",
            createdDate: comment.createdDate ?? "");

        if (comment.parentCommentId == null){
          commentsList.add(defaultComment);
        }
        else {
          CommentCardModel parentComment = commentsList.firstWhere((parent) => parent.id == comment.parentCommentId);
          parentComment.childComments ??= [];
          parentComment.childComments!.add(defaultComment);
        }
      }
    }
    return commentsList;
  }
}

class Tag {
  String? title;

  Tag({this.title});
}

class Comment {
  int? id;
  String? text;
  int? parentCommentId;
  int? userId;
  String? createdBy;
  int? countLikes;
  int? countDislikes;
  String? createdDate;

  Comment({this.id,
    this.text,
    this.parentCommentId,
    this.userId,
    this.createdBy,
    this.countLikes,
    this.countDislikes,
    this.createdDate});
}

class Poll {
  int? id;
  List<PollPages>? pollPages;
  VoteInfo? voteInfo;
  DateTime? dateExpired;
  Summary? summary;

  Poll(
      {this.id, this.pollPages, this.voteInfo, this.dateExpired, this.summary});
}

class PollPages {
  List<PollOptions>? pollOptions;

  PollPages({this.pollOptions});
}

class PollOptions {
  int? id;
  String? title;

  PollOptions({this.id, this.title});
}

class VoteInfo {
  List<PollOptions>? voteOptions;
  bool? pollExpired;

  VoteInfo({this.voteOptions, this.pollExpired});
}

class Summary {
  String? text;
  String? createdDate;

  Summary({this.text, this.createdDate});
}
