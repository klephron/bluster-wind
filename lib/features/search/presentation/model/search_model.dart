import 'package:bluster_mobile/core/network/dto/search/search_response.dart';

class SearchModel {
  int? totalPages = 0;
  int? totalElements = 0;
  int? size = 0;
  List<dynamic> content = [];
  int? number = 0;
  Map<String, dynamic>? sort = {};
  int? numberOfElements = 0;
  Map<String, dynamic>? pageable = {};
  bool? first = true;
  bool? last = true;
  bool? empty = true;

  SearchModel(
      {this.totalPages,
        this.totalElements,
        this.size,
        required this.content,
        this.number,
        this.sort,
        this.numberOfElements,
        this.pageable,
        this.first,
        this.last,
        this.empty});

  void updateSearch(SearchResponse response) {
    totalPages = response.totalPages ?? totalPages;
    totalElements = response.totalElements ?? totalElements;
    size = response.size ?? size;
    content.addAll(response.content ?? []);
    numberOfElements = response.numberOfElements ?? numberOfElements;
    number = response.number ?? number;
    sort = response.sort ?? sort;
    pageable = response.pageable ?? pageable;
    first = response.first ?? first;
    last = response.last ?? last;
    empty = response.empty ?? empty;
  }
}