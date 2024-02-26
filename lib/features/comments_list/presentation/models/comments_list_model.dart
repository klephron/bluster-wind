import 'package:bluster_mobile/network/dto/comments_list/comments_list_response.dart';
import 'package:bluster_mobile/core/ui/comment_card/comment_card_model.dart';

// TODO убрать dynamic, делать полный парсинг в data слое
class CommentsListModel {
  int? totalPages;
  int? totalElements;
  int? size;
  List<dynamic> content;
  int? number;
  Map<String, dynamic>? sort;
  Map<String, dynamic>? pageable;
  int? numberOfElements;
  bool? first;
  bool? last;
  bool? empty;

  CommentsListModel({this.totalPages = 0,
    this.totalElements = 0,
    this.size = 0,
    required this.content,
    this.number = 0,
    this.sort,
    this.pageable,
    this.numberOfElements = 0,
    this.first = false,
    this.last = false,
    this.empty = false
  });

  void updateCommentsList(CommentsResponse response) {

    totalPages = response.totalPages ?? totalPages;
    totalElements = response.totalElements ?? totalElements;
    size = response.size ?? size;
    content.addAll(response.content ?? []);
    number = response.number ?? number;
    sort = response.sort ?? sort;
    pageable = response.pageable ?? pageable;
    numberOfElements = response.numberOfElements ?? numberOfElements;
    first = response.first ?? first;
    last = response.last ?? last;
    empty = response.empty ?? empty;
  }


  List<CommentCardModel> convertToCommentList() {
    List<CommentCardModel> comments = [];

    for (var jsonComment in content) {
      CommentCardModel comment = CommentCardModel.fromJson(jsonComment);
      if(comment.parentCommentId == null){
        comments.add(comment);
      }

      if (jsonComment['parentCommentId'] != null) {
        if (totalElements != null) {
          totalElements = totalElements! - 1;
        }
        CommentCardModel parentComment = comments
            .firstWhere((parent) => parent.id == jsonComment['parentCommentId']);
        parentComment.childComments ??= [];
        parentComment.childComments!.add(comment);
      }
    }

    return comments;
  }
}

