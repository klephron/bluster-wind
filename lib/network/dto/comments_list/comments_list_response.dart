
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