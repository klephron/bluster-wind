
class DiscussionResponse {
  int? discussionId;
  String? title;
  String? text;
  String? createdBy;
  int? userId;
  double? createdDate;
  String? discussionDesign;
  bool? isPollInside;
  List<TagsResponse>? tags;
  int? countLikes;
  int? countOfComments;
  List<CommentsResponse>? comments;
  int? watchCount;
  PollResponse? poll;

  DiscussionResponse(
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

  DiscussionResponse.fromJson(Map<String, dynamic> json) {
    discussionId = json['discussionId'];
    title = json['title'];
    text = json['text'];
    createdBy = json['createdBy'];
    userId = json['userId'];
    createdDate = json['createdDate'];
    discussionDesign = json['discussionDesign'];
    isPollInside = json['isPollInside'];
    if (json['tags'] != null) {
      tags = <TagsResponse>[];
      json['tags'].forEach((v) {
        tags!.add(TagsResponse.fromJson(v));
      });
    }
    countLikes = json['countLikes'];
    countOfComments = json['countOfComments'];
    if (json['comments'] != null) {
      comments = <CommentsResponse>[];
      json['comments'].forEach((v) {
        comments!.add(CommentsResponse.fromJson(v));
      });
    }
    watchCount = json['watchCount'];
    poll = json['poll'] != null ? PollResponse.fromJson(json['poll']) : null;
  }
}

class TagsResponse {
  String? title;

  TagsResponse({this.title});

  TagsResponse.fromJson(Map<String, dynamic> json) {
    title = json['title'];
  }
}

class CommentsResponse {
  int? id;
  String? text;
  int? parentCommentId;
  int? userId;
  String? createdBy;
  int? countLikes;
  int? countDislikes;
  double? createdDate;

  CommentsResponse(
      {this.id,
        this.text,
        this.parentCommentId,
        this.userId,
        this.createdBy,
        this.countLikes,
        this.countDislikes,
        this.createdDate});

  CommentsResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    text = json['text'];
    parentCommentId = json['parentCommentId'];
    userId = json['userId'];
    createdBy = json['createdBy'];
    countLikes = json['countLikes'];
    countDislikes = json['countDislikes'];
    createdDate = json['createdDate'];
  }
}

class PollResponse {
  int? id;
  List<PollPagesResponse>? pollPages;
  VoteInfoResponse? voteInfo;
  double? dateExpired;
  SummaryResponse? summary;

  PollResponse(
      {this.id, this.pollPages, this.voteInfo, this.dateExpired, this.summary});

  PollResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    if (json['pollPages'] != null) {
      pollPages = <PollPagesResponse>[];
      json['pollPages'].forEach((v) {
        pollPages!.add(PollPagesResponse.fromJson(v));
      });
    }
    voteInfo = json['voteInfo'] != null
        ? VoteInfoResponse.fromJson(json['voteInfo'])
        : null;
    dateExpired = json['dateExpired'];
    summary =
    json['summary'] != null ? SummaryResponse.fromJson(json['summary']) : null;
  }
}

class PollPagesResponse {
  List<PollOptionsResponse>? pollOptions;

  PollPagesResponse({this.pollOptions});

  PollPagesResponse.fromJson(Map<String, dynamic> json) {
    if (json['pollOptions'] != null) {
      pollOptions = <PollOptionsResponse>[];
      json['pollOptions'].forEach((v) {
        pollOptions!.add(PollOptionsResponse.fromJson(v));
      });
    }
  }
}

class PollOptionsResponse {
  int? id;
  String? title;

  PollOptionsResponse({this.id, this.title});

  PollOptionsResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
  }
}

class VoteInfoResponse {
  List<PollOptionsResponse>? voteOptions;
  bool? pollExpired;

  VoteInfoResponse({this.voteOptions, this.pollExpired});

  VoteInfoResponse.fromJson(Map<String, dynamic> json) {
    if (json['voteOptions'] != null) {
      voteOptions = <PollOptionsResponse>[];
      json['voteOptions'].forEach((v) {
        voteOptions!.add(PollOptionsResponse.fromJson(v));
      });
    }
    pollExpired = json['pollExpired'];
  }
}

class SummaryResponse {
  String? text;
  String? createdDate;

  SummaryResponse({this.text, this.createdDate});

  SummaryResponse.fromJson(Map<String, dynamic> json) {
    text = json['text'];
    createdDate = json['createdDate'];
  }
}