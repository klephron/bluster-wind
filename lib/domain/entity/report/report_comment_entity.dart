class ReportCommentEntity {
  int? userId;
  String? reportCause;
  int? commentId;
  String? description;
  double? date;

  ReportCommentEntity(
      {this.userId,
      this.reportCause,
      this.commentId,
      this.description,
      this.date});
}
