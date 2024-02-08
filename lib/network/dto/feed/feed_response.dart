class FeedResponse {
  int? totalPages;
  int? totalElements;
  int? size;
  List<ContentResponse>? content;
  int? number;
  SortResponse? sort;
  PageableResponse? pageable;
  int? numberOfElements;
  bool? first;
  bool? last;
  bool? empty;

  FeedResponse(
      {this.totalPages,
        this.totalElements,
        this.size,
        this.content,
        this.number,
        this.sort,
        this.pageable,
        this.numberOfElements,
        this.first,
        this.last,
        this.empty});

  FeedResponse.fromJson(Map<String, dynamic> json) {
    totalPages = json['totalPages'];
    totalElements = json['totalElements'];
    size = json['size'];
    if (json['content'] != null) {
      content = <ContentResponse>[];
      json['content'].forEach((v) {
        content!.add(ContentResponse.fromJson(v));
      });
    }
    number = json['number'];
    sort = json['sort'] != null ? SortResponse.fromJson(json['sort']) : null;
    pageable = json['pageable'] != null
        ? PageableResponse.fromJson(json['pageable'])
        : null;
    numberOfElements = json['numberOfElements'];
    first = json['first'];
    last = json['last'];
    empty = json['empty'];
  }
}

class ContentResponse {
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

  ContentResponse(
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
        this.watchCount});

  ContentResponse.fromJson(Map<String, dynamic> json) {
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
  }
}

class TagsResponse {
  String? title;

  TagsResponse({this.title});

  TagsResponse.fromJson(Map<String, dynamic> json) {
    title = json['title'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    return data;
  }
}

class CommentsResponse {
  int? id;
  String? text;
  int? parentCommentId;
  int? countLikes;
  int? countDislikes;
  double? createdDate;

  CommentsResponse(
      {this.id,
        this.text,
        this.parentCommentId,
        this.countLikes,
        this.countDislikes,
        this.createdDate});

  CommentsResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    text = json['text'];
    parentCommentId = json['parentCommentId'];
    countLikes = json['countLikes'];
    countDislikes = json['countDislikes'];
    createdDate = json['createdDate'];
  }
}

class SortResponse {
  bool? empty;
  bool? sorted;
  bool? unsorted;

  SortResponse({this.empty, this.sorted, this.unsorted});

  SortResponse.fromJson(Map<String, dynamic> json) {
    empty = json['empty'];
    sorted = json['sorted'];
    unsorted = json['unsorted'];
  }
}

class PageableResponse {
  int? offset;
  SortResponse? sort;
  int? pageNumber;
  int? pageSize;
  bool? paged;
  bool? unpaged;

  PageableResponse(
      {this.offset,
        this.sort,
        this.pageNumber,
        this.pageSize,
        this.paged,
        this.unpaged});

  PageableResponse.fromJson(Map<String, dynamic> json) {
    offset = json['offset'];
    sort = json['sort'] != null ? SortResponse.fromJson(json['sort']) : null;
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    paged = json['paged'];
    unpaged = json['unpaged'];
  }
}
