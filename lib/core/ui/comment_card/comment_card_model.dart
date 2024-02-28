import 'package:bluster_mobile/core/utils/date_converter.dart';

class CommentCardModel {
  final int id;
  final String text;
  final int? parentCommentId;
  final int? userId;
  final int? countLikes;
  final int? countDislikes;
  final String? createdBy;
  final String? createdDate;
  List<CommentCardModel>? childComments;

  CommentCardModel({
    required this.id,
    required this.text,
    required this.parentCommentId,
    required this.userId,
    required this.countLikes,
    required this.countDislikes,
    required this.createdBy,
    required this.createdDate,
    this.childComments,
  });

  factory CommentCardModel.fromJson(Map<String, dynamic> json) {
    return CommentCardModel(
      id: json['id'],
      text: json['text'],
      parentCommentId: json['parentCommentId'],
      userId: json['userId'],
      countLikes: json['countLikes'],
      countDislikes: json['countDislikes'],
      createdBy: json['createdBy'],
      createdDate: DateConverter.timestampToDateString(json['createdDate']), //TODO переделать все, убрать dynamic, сделать нормальный парсинг в data слое
    );
  }

  @override
  String toString() {
    return 'CommentCardModel{id: $id, text: $text, parentCommentId: $parentCommentId, countLikes: $countLikes, countDislikes: $countDislikes, childComments: $childComments}';
  }
}