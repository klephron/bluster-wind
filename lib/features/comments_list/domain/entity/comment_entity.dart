class CommentEntityRequest {
  final String? text;
  final int? parentCommentId;

  CommentEntityRequest({
    required this.text,
    required this.parentCommentId,
  });

  Map<String, dynamic> toJson() => {
    "text": text,
    "parentCommentId": parentCommentId,
  };
}
