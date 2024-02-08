class FeedResponse {
  int? totalPages;
  int? totalElements;
  int? size;
  List<dynamic>? content;
  int? number;
  Map<String, dynamic>? sort;
  int? numberOfElements;
  Map<String, dynamic>? pageable;
  bool? first;
  bool? last;
  bool? empty;

  FeedResponse({
    this.totalPages,
    this.totalElements,
    this.size,
    this.content,
    this.number,
    this.sort,
    this.numberOfElements,
    this.pageable,
    this.first,
    this.last,
    this.empty
  });

  FeedResponse.fromJson(Map<String, dynamic> json) {
    totalPages = json['totalPages'];
    totalElements = json['totalElements'];
    size = json['size'];
    content = json['content'];
    number = json['number'];
    sort = json['sort'];
    numberOfElements = json['numberOfElements'];
    pageable = json['pageable'];
    first = json['first'];
    last = json['last'];
    empty = json['empty'];
  }
}
