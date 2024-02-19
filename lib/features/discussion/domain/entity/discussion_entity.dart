import 'package:bluster_mobile/core/ui/comment_card/comment_card_model.dart';

class DiscussionEntity {
  int? discussionId;
  String? title;
  String? text;
  String? createdBy;
  int? userId;
  String? createdDate; // Todo наверно не string
  String? discussionDesign;
  bool? isPollInside;
  List<Tags>? tags;
  int? countLikes;
  int? countOfComments;
  List<Comments>? comments;
  int? watchCount;
  Poll? poll;

  DiscussionEntity({this.discussionId,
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
    List<CommentCardModel> result = [];

    if (comments != null) {
      for (var comment in comments!) {
        result.add(CommentCardModel(
            id: comment.id ?? 0,
            text: comment.text ?? "",
            parentCommentId: comment.parentCommentId,
            userId: comment.userId,
            countLikes: comment.countLikes,
            countDislikes: comment.countDislikes,
            createdBy: comment.createdBy ?? "Unknown",
            createdDate: comment.createdDate ?? ""));
      }
    }

    return result;
  }
}

class Tags {
  String? title;

  Tags({this.title});
}

class Comments {
  int? id;
  String? text;
  int? parentCommentId;
  int? userId;
  String? createdBy;
  int? countLikes;
  int? countDislikes;
  String? createdDate; // Todo наверно не string

  Comments({this.id,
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
  String? dateExpired;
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
  PollOptions? voteOption;
  bool? pollExpired;

  VoteInfo({this.voteOption, this.pollExpired});
}

class Summary {
  String? text;
  String? createdDate;

  Summary({this.text, this.createdDate});
}
