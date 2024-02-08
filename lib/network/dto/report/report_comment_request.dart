
class ReportCommentRequest {
  int? userId;
  String? reportCause;
  int? commentId;
  String? description;
  double? date;

  ReportCommentRequest(
      {this.userId,
        this.reportCause,
        this.commentId,
        this.description,
        this.date});

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userId'] = userId;
    data['reportCause'] = reportCause;
    data['commentId'] = commentId;
    data['description'] = description;
    data['date'] = date;
    return data;
  }
}