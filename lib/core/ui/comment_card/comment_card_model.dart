class CommentCardModel {
  final int id;
  final String text;
  final int? parentCommentId;
  final int? userId;
  final int? countLikes;
  final int? countDislikes;
  final String name;
  final String createdDate;
  final String image;
  List<CommentCardModel>? childComments;

  CommentCardModel({
    required this.id,
    required this.text,
    required this.parentCommentId,
    required this.userId,
    required this.countLikes,
    required this.countDislikes,
    required this.name,
    required this.createdDate,
    required this.image,
    this.childComments,
  });

  //TODO бэк добавит недостающие поля
  factory CommentCardModel.fromJson(Map<String, dynamic> json) {
    return CommentCardModel(
      id: json['id'],
      text: json['text'],
      parentCommentId: json['parentCommentId'],
      userId: json['userId'],
      countLikes: json['countLikes'],
      countDislikes: json['countDislikes'],
      name: 'TODO',
      createdDate: 'TODO',
      image: 'TODO',
    );
  }

  @override
  String toString() {
    return 'CommentCardModel{id: $id, text: $text, parentCommentId: $parentCommentId, countLikes: $countLikes, countDislikes: $countDislikes, childComments: $childComments}';
  }
}