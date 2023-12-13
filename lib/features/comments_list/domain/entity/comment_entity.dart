class CommentEntity {
  final String? text;
  final int? parentCommentId;

  CommentEntity({
    required this.text,
    required this.parentCommentId,
  });

  Map<String, dynamic> toJson() => {
    "text": text,
    "parentCommentId": parentCommentId,
  };
}
