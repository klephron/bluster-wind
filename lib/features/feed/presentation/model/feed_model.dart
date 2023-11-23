import 'package:bluster_mobile/core/network/dto/feed/feed_response.dart';

class FeedModel {
  int? totalPages = 0;
  int? totalElements = 0;
  int? size = 0;
  List<dynamic>? content = [];
  int? number = 0;
  Map<String, dynamic>? sort = {};
  int? numberOfElements = 0;
  Map<String, dynamic>? pageable = {};
  bool? first = true;
  bool? last = true;
  bool? empty = true;

  FeedModel(
      {this.totalPages,
      this.totalElements,
      this.size,
      this.content,
      this.number,
      this.sort,
      this.numberOfElements,
      this.pageable,
      this.first,
      this.last,
      this.empty});

  void updateFeed(FeedResponse response) {
    totalPages = response.totalPages ?? totalPages;
    totalElements = response.totalElements ?? totalElements;
    size = response.size ?? size;
    content = response.content ?? content;
    numberOfElements = response.numberOfElements ?? numberOfElements;
    number = response.number ?? number;
    sort = response.sort ?? sort;
    pageable = response.pageable ?? pageable;
    first = response.first ?? first;
    last = response.last ?? last;
    empty = response.empty ?? empty;
  }
}
