
class CommentsResponse {
  int? totalPages;
  int? totalElements;
  int? size;
  List<dynamic>? content;
  int? number;
  Map<String, dynamic>? sort;
  Map<String, dynamic>? pageable;
  int? numberOfElements;
  bool? first;
  bool? last;
  bool? empty;

  CommentsResponse(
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

  CommentsResponse.fromJson(Map<String, dynamic> json) {
    totalPages = json['totalPages'];
    totalElements = json['totalElements'];
    size = json['size'];
    content = json['content'];
    number = json['number'];
    sort = json['sort'];
    pageable = json['pageable'];
    numberOfElements = json['numberOfElements'];
    first = json['first'];
    last = json['last'];
    empty = json['empty'];
  }
}

/*class ContentResponse {
  int? id;
  String? text;
  int? parentCommentId;
  int? countLikes;
  int? countDislikes;

  ContentResponse(
      {this.id,
        this.text,
        this.parentCommentId,
        this.countLikes,
        this.countDislikes});

  ContentResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    text = json['text'];
    parentCommentId = json['parentCommentId'];
    countLikes = json['countLikes'];
    countDislikes = json['countDislikes'];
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
  bool? unpaged;
  bool? paged;
  int? pageNumber;
  int? pageSize;

  PageableResponse(
      {this.offset,
        this.sort,
        this.unpaged,
        this.paged,
        this.pageNumber,
        this.pageSize});

  PageableResponse.fromJson(Map<String, dynamic> json) {
    offset = json['offset'];
    sort = json['sort'] != null ? SortResponse.fromJson(json['sort']) : null;
    unpaged = json['unpaged'];
    paged = json['paged'];
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
  }
}*/