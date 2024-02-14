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

  DiscussionEntity(
      {this.discussionId,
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
  String? createdDate;   // Todo наверно не string

  Comments(
      {this.id,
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
